
#!/bin/bash

# Create a timestamp for the report filename
TIMESTAMP=$(date +"%Y-%m-%d_%H%M%S")

# Define the log file location
LOG_DIR="/root/linux-operations-toolkit/logs"
LOG_FILE="$LOG_DIR/health_$TIMESTAMP.log"

# Create log directory if it doesn't exist
mkdir -p "$LOG_DIR"

# Save the health report to the log file
{
    echo "================================"
    echo "       SYSTEM HEALTH REPORT"
    echo "================================"

    echo ""
    echo "Hostname:"
    hostname

    echo ""
    echo "Date and Time:"
    date

    echo ""
    echo "System Uptime:"
    uptime

    echo ""
    echo "CPU Cores:"
    nproc

    echo ""
    echo "Memory Usage:"
    free -h

    echo ""
    echo "Disk Usage:"
    df -h /

    echo ""
    echo "Top 5 CPU-consuming Processes:"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

    echo ""
    echo "================================"
    echo "       REPORT COMPLETED"
    echo "================================"

} > "$LOG_FILE"

# Delete monitoring logs older than 7 days
find "$LOG_DIR" -type f -name "health_*.log" -mmin +10080 -delete

# Display report location
echo "System health report generated successfully!"
echo "Saved at: $LOG_FILE"

# Display report on terminal
cat "$LOG_FILE"

