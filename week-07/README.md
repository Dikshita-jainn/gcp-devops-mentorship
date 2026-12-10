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
