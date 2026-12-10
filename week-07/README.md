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
