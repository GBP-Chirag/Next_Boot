#!/usr/bin/env bash

# List of C/C++ compilers and utilities to check
TOOLS=("gcc" "g++" "clang" "clang++" "make" "cmake" "ninja" "gdb" "lldb")

echo "Checking C/C++ Compilers and Utilities..."
echo "-----------------------------------------"

for tool in "${TOOLS[@]}"; do
    if command -v "$tool" >/dev/null 2>&1; then
        # Fetch the first line of --version output
        version=$("$tool" --version 2>/dev/null | head -n 1)
        printf "[INSTALLED] %-10s -> %s\n" "$tool" "$version"
    else
        printf "[MISSING]   %-10s\n" "$tool"
    fi
done
