#!/bin/bash

# Records the current execution date and time
echo "Date: $(date)" >> /var/log/system_monitor.log

# Adds a header for the CPU usage section
echo "CPU Usage:" >> /var/log/system_monitor.log

# Collects CPU usage information using top in batch mode
# and keeps only the processor-related line
top -b -n1 | grep "Cpu(s)" >> /var/log/system_monitor.log

# Adds a header for the memory section
echo "Memory Usage:" >> /var/log/system_monitor.log

# Displays RAM and swap usage in human-readable format
free -h >> /var/log/system_monitor.log

# Adds a header for the storage section
echo "Disk Usage:" >> /var/log/system_monitor.log

# Displays filesystem usage in human-readable format
df -h >> /var/log/system_monitor.log

# Adds a separator between script executions
echo "-----------------------------" >> /var/log/system_monitor.log
