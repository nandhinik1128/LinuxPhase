# Task 7 Notes – Shell Scripting & Automation

## Core Concepts
- **Shebang (`#!/bin/bash`):** Tells Linux which interpreter to use to execute the script.
- **Variables:** `NAME="Nandhini"` (no spaces around `=`); reference with `$NAME`.
- **User Input:** `read -p "Enter name: " NAME`
- **Command-Line Arguments:** `$1`, `$2` (positional args), `$#` (count), `$0` (script name).
- **Conditionals:** `if [ condition ]; then ... elif ... else ... fi` and `case $var in ... esac`.
- **Loops:** `for i in 1 2 3; do ... done` and `while [ condition ]; do ... done`.
- **Functions:** `my_func() { echo "Hello"; }`
- **Exit Status (`$?`):** `0` means success; non-zero (`1`, `2`, etc.) indicates an error.
