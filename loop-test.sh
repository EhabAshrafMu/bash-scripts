#!/usr/bin/env bash
echo "--- 1. unquoted \$* ---"
echo "Results: Arguments are split on spaces (WRONG)"
echo "Loop count depends on word-splitting"
for arg in $*; do
	echo "Argument: '$arg'"
done
echo
echo "--- 2. Quoted \"\$*\" ---"
echo "Result: Loop runs 1 time (WRONG)"
echo "\"$*\" expands to ONE string: all args joined by spaces"
for arg in "$*"; do
	echo "Argument: '$arg'"
done
echo
echo "--- 3. unquoted \$@ ---"
echo "Result: Arguments are split on spaces (WRONG)"
echo "Same problem as \$*: word splitting"
for arg in $@; do
	echo "Argument: '$arg'"
done
echo 
echo "--- 4. Quoted \"\$@\" (Correct way) ---"
echo "Result: Loop runs once per REAL argument (CORRECT)"
echo "\"\$@\" preserves each argument as a separate item"
for arg in "$@"; do
	echo "Argument: '$arg'"
done
