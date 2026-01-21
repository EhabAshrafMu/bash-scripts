#!/usr/bin/env bash
#
# A script to check the health of multiple remote servers via SSH
#
# Usage: ./server_health_check.sh -f <servers_file> -u <remote_user>
#
# set -e: exit immediately if a command fails
# set -u: exit if an undefined variable is used
# set -o pipefail: if any command fails, the whole pipeline fails
set -euo pipefail

# We make a temp log file to record everything for later debugging using mktemp
LOG_FILE=$(mktemp /tmp/server_health.XXXXXX.log)
readonly LOG_FILE

# We log an informational message to the screen and to the log file
log_info() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [INFO] $1" | tee -a "$LOG_FILE"
}

# Log errors and send it to stderr
log_error() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [ERROR] $1" | tee -a "$LOG_FILE" >&2
}

# A function that prints the script usage
print_usage() {
    echo "Usage: $0 -f <servers_file> -u <remote_user>"
    echo "    -f: path to the file containing the list of servers (one server per line)"
    echo "    -u: The remote SSH user to connect"
    echo "    -h: Display the help message"
}

# Define a cleanup function to remove the log file after the script
cleanup() {
    echo "Cleaning up the temporary log file: $LOG_FILE"
    rm -f "$LOG_FILE"
}

# The function that performs the health check
check_server() {
    local server="$1"
    local user="$2"
    log_info "--- Checking server: $server ---"
    
    # We use a here document to send a batch of commands in one connection
    if ! ssh -n -o ConnectTimeout=5 -o StrictHostKeyChecking=yes "${user}@${server}" << 'EOF'
# Uptime Check
echo "--- System Uptime ---"
uptime

# Disk Check
echo "--- Disk Usage (Root /) ---"
df -h / | awk 'NR==2 {print "Used: " $5 " (" $3 "/" $2")"}'

# Memory Check
echo "--- Memory Usage ---"
free -m | awk 'NR==2 {printf "Used: %sMB / Total: %sMB (%.2f%%)\n", $3, $2, ($3/$2)*100}'

# Security check: SSH failures
echo "--- Security checks (SSH) ---"
AUTH_LOG="/var/log/secure"
[[ ! -f "$AUTH_LOG" ]] && AUTH_LOG="/var/log/auth.log"
if [[ -f "$AUTH_LOG" ]]; then
    count=$(grep -c "Failed password" "$AUTH_LOG" 2>/dev/null || echo "0")
    echo "Failed SSH Attempts: $count"
else
    echo "No auth log file found"
fi
EOF
    then
        log_error "Failed to connect or execute commands on $server"
        return 1
    fi
    
    log_info "Successfully checked $server"
    return 0
}

# Main function: Core logic of the script
main() {
    local server_file=""
    local remote_user=""
    
    # --- Arguments parsing (using getopts) ---
    while getopts ":f:u:h" opt; do
        case "$opt" in
            f)
                server_file="$OPTARG"
                ;;
            u)
                remote_user="$OPTARG"
                ;;
            h)
                print_usage
                exit 0
                ;;
            \?) # Invalid flag
                log_error "Invalid option: -$OPTARG"
                print_usage
                exit 2
                ;;
            :) # Missing the flag argument
                log_error "Option -$OPTARG requires an argument."
                print_usage
                exit 3
                ;;
        esac
    done
    
    # --- Input Validation ---
    if [[ -z "$server_file" || -z "$remote_user" ]]; then
        log_error "Missing required arguments"
        print_usage
        exit 4
    fi
    
    if [[ ! -f "$server_file" ]]; then
        log_error "Server file not found: $server_file"
        exit 5
    fi
    
    # All checks passed! Now we move to the core logic
    # Define an array to hold the servers
    declare -a servers=()
    
    # Read the server file line by line
    while IFS= read -r line; do
        # Skip empty lines and comments
        if [[ -z "$line" || "$line" == \#* ]]; then
            continue
        fi
        servers+=("$line")
    done < "$server_file"
    
    if [[ ${#servers[@]} -eq 0 ]]; then
        log_error "No servers found in $server_file. Exiting..."
        exit 6
    fi
    
    log_info "Configuration valid. Starting health checks"
    log_info "Found ${#servers[@]} server(s) to check. Starting..."
    
    # Looping through the array
    local failed_count=0
    for server_host in "${servers[@]}"; do
        if ! check_server "$server_host" "$remote_user"; then
            ((failed_count++)) || true
        fi
        echo ""  # Add blank line between servers for readability
    done
    
    log_info "All checks completed. Failed: $failed_count / ${#servers[@]}"
    
    # Exit with error if any server failed
    if [[ $failed_count -gt 0 ]]; then
        exit 7
    fi
}

# We use trap to call the cleanup function for any reason
trap cleanup EXIT INT TERM

# Call main with all script arguments
main "$@"
