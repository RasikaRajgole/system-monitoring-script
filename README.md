# System Monitoring Script

## 📌 Description
This script monitors system resources such as disk usage, memory usage, and CPU processes. 
It alerts the user when predefined thresholds are exceeded.

## ⚙️ Features
- Monitors Disk Usage
- Monitors Memory Usage
- Displays Top CPU-consuming Processes
- Generates Alerts when thresholds exceed
- Logs output to a file (monitor.log)

## 📊 Thresholds
- Disk Usage Threshold: 80%
- Memory Usage Threshold: 80%

## ▶️ How to Run
bash system_monitor.sh

## 🧪 Sample Output
===== System Monitoring =====
Disk Usage: 85%
ALERT: Disk usage is above 80%
Memory Usage: 70%
Top 5 CPU-consuming processes:
...

## 📁 Files
- system_monitor.sh
- monitor.log
- README.md