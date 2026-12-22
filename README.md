# Linux Operations Toolkit

A beginner-friendly DevOps project built using Bash scripting on Ubuntu Linux.

## Module 1: System Health Monitor

A Bash script that collects and reports basic Linux system health information.

### Features

- Displays hostname and current date/time.
- Checks system uptime and CPU cores.
- Reports memory and disk usage.
- Displays the top five CPU-consuming processes.
- Automatically saves timestamped health reports.
- Deletes monitoring logs older than seven days.

### Requirements

- Ubuntu Linux
- Bash
- Standard Linux utilities: `hostname`, `uptime`, `free`, `df`, `ps`, `find`

### How to Run

```bash
chmod +x monitoring/system_health.sh
./monitoring/system_health.sh
```

### Project Structure

```text
linux-operations-toolkit/
├── monitoring/
│   └── system_health.sh
├── backup/
├── ssh/
├── logs/
└── README.md
```

## Learning Objectives

- Linux command-line operations
- Bash scripting
- File management and permissions
- Process and resource monitoring
- Log management and automation

More modules, including automated backups and SSH operations, will be added as the project develops.
