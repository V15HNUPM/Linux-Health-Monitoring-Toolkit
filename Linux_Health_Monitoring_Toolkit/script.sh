#!/bin/bash

# ===============================
# Linux Health Monitoring Toolkit
# ===============================

show_header() {
    echo "=============================================="
    echo "         LINUX SYSTEM HEALTH REPORT"
    echo "=============================================="
    echo "Hostname       : $(hostname)"
    echo "Kernel Version : $(uname -r)"
    echo "Current User   : $(whoami)"
    echo "Generated At   : $(date)"
    echo
}

show_cpu() {
    cpu_usage=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}')

    echo "CPU Usage"
    printf "  %.2f%%\n\n" "$cpu_usage"
}

show_memory() {
    memory_usage=$(free | awk '/Mem:/ {print ($3/$2)*100}')

    echo "Memory Usage"
    printf "  %.2f%%\n\n" "$memory_usage"
}

show_disk() {
    disk_usage=$(df / | awk 'END {gsub("%",""); print $5}')

    echo "Disk Usage"
    echo "  ${disk_usage}%"
    echo
}

show_memory_processes() {
    echo "Top 5 Memory Processes"
    ps -eo pid,user,%mem,cmd --sort=-%mem | head -n 6
    echo
}

show_cpu_processes() {
    echo "Top 5 CPU Processes"
    ps -eo pid,user,%cpu,cmd --sort=-%cpu | head -n 6
    echo
}

show_logged_users() {
    echo "Logged In Users"
    who
    echo
}

show_running_services() {
    echo "Running Services (Top 10)"
    systemctl list-units --type=service --state=running --no-pager | head -n 11
    echo
}

show_failed_services() {
    echo "Failed Services"

    if systemctl --failed --no-pager | grep -q ".service"; then
        systemctl --failed --no-pager
    else
        echo "No failed services found."
    fi

    echo
}

show_last_logins() {
    echo "Last 20 Logins"
    last -n 20
    echo
}

show_uptime() {
    echo "System Uptime"
    uptime -p
    echo
}

show_full_report() {
    show_header
    show_cpu
    show_memory
    show_disk
    show_memory_processes
    show_cpu_processes
    show_logged_users
    show_running_services
    show_failed_services
    show_last_logins
    show_uptime

    echo "=============================================="
    echo "           End of System Report"
    echo "=============================================="
}

case "$1" in
    cpu)
        show_cpu
        ;;
    memory)
        show_memory
        ;;
    disk)
        show_disk
        ;;
    full|"")
        show_full_report
        ;;
    *)
        echo "Usage: $0 [cpu|memory|disk|full]"
        exit 1
        ;;
esac