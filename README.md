#System Health Monitoring Script

A simple Bash-based system health monitoring tool that checks disk usage, running services, memory, and CPU. It can also generate full system reports and send email alerts when disk usage exceeds a defined threshold.

#Features

Disk, CPU, and memory usage checks

Running services monitoring

Automatic storage alert via email

Full system health report generation

Interactive menu-driven interface

#Requirements

Install mail utility:

sudo apt install mailutils -y

#Usage

Run the script:

sudo bash sys_health.sh


Follow the on-screen menu to select health check options or send reports.

Configuration

Update email and threshold in the script:

EMAIL="girishlatake2005@gmail.com"
THRESHOLD=80