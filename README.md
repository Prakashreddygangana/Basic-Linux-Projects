# Linux System Administration and Automation Projects

## About This Repository

I created this repository to improve my practical knowledge of Linux system administration and shell scripting. My main goal is to understand how Linux servers are managed, monitored, maintained and troubleshot in real-world IT environments.

This repository contains eight Linux automation projects, starting with basic server monitoring and progressing to centralized infrastructure monitoring and security auditing.

Each project focuses on a different Linux administration task and demonstrates how Bash scripting can help automate repetitive activities.

## Technologies Used

- Linux
- Red Hat Enterprise Linux (RHEL)
- Ubuntu
- Bash Shell Scripting
- Cron
- Systemd
- SSH
- Git and GitHub
- Linux Networking
- Linux Security

## Projects

### 1. Linux Server Health Monitoring

This project monitors the overall health of a Linux server by collecting CPU utilization, memory usage, disk usage, system uptime and running process information.

The script generates alerts whenever resource utilization exceeds the configured threshold.

**Script:** `health_monitor.sh`

### 2. Automated Backup and Recovery

This project automates file and directory backups using compressed archives. It also includes checksum verification, backup retention and file restoration.

The purpose of this project is to understand how backup and recovery processes help protect important application data.

**Scripts:** `backup.sh`, `restore.sh`

### 3. User and Permission Management

This project simplifies Linux user administration through an interactive shell script.

It includes user creation, group management, password locking and unlocking, user information retrieval and file permission management.

**Script:** `user_management.sh`

### 4. Automated Log Analysis System

This project analyses Linux system logs to identify errors, warnings and failed SSH password authentication attempts.

It generates a summary report that can help administrators investigate common system issues.

**Script:** `log_analyzer.sh`

### 5. Disk Space Monitoring and Alerts

This project monitors filesystem and inode utilization and generates alerts when storage usage exceeds predefined thresholds.

An additional script identifies large files that may require further investigation.

**Scripts:** `disk_monitor.sh`, `large_files.sh`

### 6. Linux Service Monitoring and Auto Restart

This project monitors the status of configured Linux services using systemd.

When an approved service fails, the script attempts to restart it and records the recovery status in a log file.

**Script:** `service_monitor.sh`

### 7. Automated Server Security Auditing

This project collects security-related information from a Linux server, including user accounts, SSH configuration, firewall status, listening ports, file permissions and authentication failures.

The script generates a read-only security audit report without automatically changing system configurations.

**Script:** `security_audit.sh`

### 8. Centralized Multi-Server Monitoring

This project uses SSH and Bash scripting to collect server health information from multiple Linux machines.

The objective is to monitor CPU usage, memory utilization, disk usage and remote server connectivity from a centralized administration system.

**Script:** `central_monitor.sh`

## Project Objectives

- Improve practical Linux administration skills.
- Automate repetitive system administration tasks.
- Understand server monitoring and troubleshooting.
- Learn backup and disaster recovery concepts.
- Improve knowledge of Linux security and access management.
- Understand service availability and incident recovery.
- Gain hands-on experience with infrastructure automation.

## How to Run

Clone or download this repository to a Linux machine.

Provide execution permission to the required shell script using `chmod +x script_name.sh`.

Execute the script using `./script_name.sh`.

Some administration scripts require root or sudo privileges. Review the source code before executing them and use a dedicated Linux lab environment for testing.

## Skills Practised

Linux System Administration, Bash Scripting, Process Management, User Administration, File Permissions, Log Analysis, Server Monitoring, Backup and Recovery, SSH, Cron Scheduling, Systemd, Security Auditing and Troubleshooting.

## Project Status

The initial source code for all eight projects has been added to the repository.

Practical testing, execution screenshots, additional documentation and further improvements are planned.

## Future Enhancements

- Email-based monitoring alerts
- Improved error handling
- Configurable monitoring thresholds
- Centralized reporting dashboard
- Automated testing
- IBM MQ monitoring and automation
- IBM App Connect Enterprise integration
- IBM Managed File Transfer monitoring

## About Me

I am an aspiring IT professional interested in Linux system administration, middleware technologies and infrastructure automation.

I am continuously improving my technical skills by working on practical projects involving Linux, IBM MQ, IBM App Connect Enterprise and IBM Managed File Transfer.

This repository is part of my technical learning journey and professional portfolio.

## Disclaimer

These projects are developed for educational and practical learning purposes. Scripts should be reviewed and tested in a safe lab environment before being used on production servers.
