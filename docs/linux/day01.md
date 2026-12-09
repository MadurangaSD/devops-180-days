# Day 01 - Linux System Health Reporter

## Project Overview

On Day 01 of the DevOps 180 Days Challenge, I created a Bash script that collects and displays important Linux system health information.

The goal was to understand basic Linux commands and practice Bash scripting.

## Learning Objectives

- Understand basic Linux system information commands.
- Practice Bash scripting fundamentals.
- Collect system health information using shell commands.
- Display command outputs in a readable report.

## Tools and Technologies

- Operating System: Ubuntu 24.04 LTS (WSL2)
- Shell: Bash
- Environment: WSL2 Ubuntu
- Version Control: Git and GitHub

## Script Features

The `system-health.sh` script reports:

| Information | Command | Purpose |
|---|---|---|
| Date and time | `date` | Displays current date and time |
| Hostname | `hostname` | Displays system hostname |
| Operating system | `grep PRETTY_NAME /etc/os-release` | Identifies the operating system |
| Kernel | `uname -r` | Displays Linux kernel version |
| Uptime | `uptime -p` | Shows how long the system has been running |
| Memory | `free -h` | Displays memory usage |
| Disk | `df -h /` | Displays root filesystem disk usage |
| CPU cores | `nproc` | Displays available processing units |
| Current user | `whoami` | Displays the logged-in username |

## Bash Script

The complete script is available in the project repository:

[View System Health Reporter Script](../assets/scripts/system-health.sh)

## What I Learned

- How to create and execute Bash scripts.
- How to collect Linux system information.
- How to use commands such as `date`, `hostname`, `uname`, `free`, and `df`.
- How to organize command output into a readable report.
- How to document and version-control a practical Linux project.

## Project Status

**Completed - Linux System Health Reporter**

**DevOps 180 Days Challenge**
