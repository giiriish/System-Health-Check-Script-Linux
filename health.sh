#!/bin/bash

# System Health Monitoring Script
# Author: Girish
# Description: Automates system health checks and sends email reports if issues are detected.

LOG_FILE="/var/log/sys_health.log"
EMAIL="girishlatake2005@gmail.com"
THRESHOLD=80  # Disk usage percentage threshold for alert

check_disk_usage() {
    echo "Checking disk usage..."
    df -h
}

monitor_services() {
    echo "Monitoring running services..."
    systemctl list-units --type=service --state=running
}

check_memory_usage() {
    echo "Checking memory usage..."
    free -m
}

check_cpu_usage() {
    echo "Checking CPU usage..."
    top -bn1 | grep "Cpu"
}

send_report() {
    REPORT="/tmp/sys_health_report.txt"
    echo "Generating system health report..."

    {
        echo "=== System Health Report ==="
        echo "Date: $(date)"
        echo -e "\nDisk Usage:"
        df -h
        echo -e "\nRunning Services:"
        systemctl list-units --type=service --state=running
        echo -e "\nMemory Usage:"
        free -m
        echo -e "\nCPU Usage:"
        top -bn1 | grep "Cpu"
    } > "$REPORT"

    mail -s "System Health Report" "$EMAIL" < "$REPORT"
    echo "Report sent successfully!"
}

check_storage_alert() {
    echo "Checking for storage alerts..."
    ALERT_FLAG=0
    ALERT_MSG=""

    while read -r line; do
        USE_PERCENT=$(echo "$line" | awk '{print $5}' | tr -d '%')
        MOUNT_POINT=$(echo "$line" | awk '{print $6}')
        if [ "$USE_PERCENT" -ge "$THRESHOLD" ]; then
            ALERT_FLAG=1
            ALERT_MSG+="Warning: Disk usage on $MOUNT_POINT is at ${USE_PERCENT}%\n"
        fi
    done < <(df -h --output=pcent,target | tail -n +2)

    if [ "$ALERT_FLAG" -eq 1 ]; then
        echo -e "$ALERT_MSG"
        echo -e "$ALERT_MSG" | mail -s "⚠️ Storage Alert: Disk Usage Exceeded ${THRESHOLD}%" "$EMAIL"
        echo "Storage alert email sent!"
    else
        echo "Disk usage is within normal limits."
    fi
}

while true; do
    echo "============================="
    echo " System Health Check Menu"
    echo "============================="
    echo "1. Check Disk Usage"
    echo "2. Monitor Running Services"
    echo "3. Assess Memory Usage"
    echo "4. Evaluate CPU Usage"
    echo "5. Send Comprehensive Report"
    echo "6. Check Storage Alert (Auto Email if Full)"
    echo "7. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1) check_disk_usage ;;
        2) monitor_services ;;
        3) check_memory_usage ;;
        4) check_cpu_usage ;;
        5) send_report ;;
        6) check_storage_alert ;;
        7) echo "Exiting..."; exit 0 ;;
        *) echo "Invalid option. Please try again." ;;
    esac

    echo "Press Enter to continue..."
    read
done
