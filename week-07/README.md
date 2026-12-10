# Week 7 – Bash Functions and Automation

## Task 1: Variables Demo

### Script
`bash/variables-demo.sh`

### Concepts learned
- Variables store values.
- `SERVICE="nginx"` stores a fixed value.
- `HOST=$(hostname)` executes a command and stores its output.
- `$SERVICE` and `$HOST` retrieve stored values.

### Validation
Command: `bash -n week-07/bash/variables-demo.sh`

Result: Exit code 0 – no syntax errors.

### Execution
Command: `bash week-07/bash/variables-demo.sh`

Output:
- Service: nginx
- Host: week3-linux-vm

Result: Successful.

## Task 2: Bash Debugging

### Script
`bash/debug.sh`

### Errors identified
1. Incorrect variable assignment:
   - Incorrect: `SERVICE = "nginx"`
   - Correct: `SERVICE="nginx"`
2. Incorrect if condition:
   - Incorrect: `if[ "$SERVICE" = "nginx" ]; then`
   - Correct: `if [ "$SERVICE" = "nginx" ]; then`

### Debugging and validation
- Used `cat -n` to inspect the script with line numbers.
- Used `bash -n` to identify syntax errors.
- Syntax check initially returned exit code 2.
- After correcting both errors, syntax check returned exit code 0.
- Executed the script successfully.

### Expected output
`Checking Nginx`

### Learning
Syntax validation does not guarantee correct runtime behaviour. An incorrect variable assignment can pass `bash -n` but fail during execution.

## Task 3: Bash Functions

### Scripts
- `bash/functions-demo.sh`
- `bash/health-functions.sh`
- `bash/return-demo.sh`

### Concepts learned
- Functions are reusable blocks of commands.
- A function executes when it is called.
- `return 0` indicates success.
- `return 1` indicates failure.
- `return` ends the current function.
- `exit` terminates the entire script.

### Testing
- All scripts passed `bash -n`.
- `functions-demo.sh` printed `Hello!`.
- `health-functions.sh` printed `Nginx is running`, exit code 0.
- `return-demo.sh` continued after `return 0` and stopped after `exit 1`.

### Result
Successfully demonstrated Bash function definition, execution and return status handling.
