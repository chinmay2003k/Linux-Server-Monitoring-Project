
#!/bin/bash

cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
mem_usage=$(free | grep Mem | awk '{printf("%.2f"), $3/$2 * 100}')
disk_usage=$(df -h / | awk 'NR==2 {print $5}')

echo "$(date): CPU=$cpu_usage%, MEM=$mem_usage%, DISK=$disk_usage" >> server_monitor.log
