# Day 05 – Linux Services & systemd

## Overview

On Day 05 of my 180-day DevOps and DevSecOps learning journey, I explored Linux services, systemd, service management, and system logging.

I learned how Linux manages background services, how to inspect their status, and how to troubleshoot service-related issues using `systemctl` and `journalctl`.

**Learning Environment:**
- Operating System: Ubuntu 24.04 LTS
- Environment: WSL2
- Service Manager: systemd 255
- Shell: Bash

---

## 1. Understanding Linux Services

A Linux service is a background process that provides functionality to the operating system or other applications.

Services usually operate without direct user interaction.

Examples:

| Service | Purpose |
|---|---|
| cron | Executes scheduled tasks |
| ssh | Provides remote login access |
| rsyslog | Handles system logging |
| systemd-resolved | Provides network name resolution |
| dbus | Provides communication between system processes |

### What is a Daemon?

A daemon is a background process that runs independently and provides services to the system or applications.

Examples include `cron` and `sshd`.

---

## 2. Understanding systemd

`systemd` is the system and service manager used by Ubuntu.

It is responsible for:

- Initializing the Linux userspace environment.
- Managing system services.
- Starting and stopping services.
- Managing system units and dependencies.
- Monitoring service states.
- Providing centralized logging through the systemd journal.

### Understanding PID 1

PID 1 is the first userspace process started by the Linux kernel.

In my Ubuntu WSL environment, PID 1 is systemd.

Command:

```bash
ps -p 1 -o pid,comm,args
```

Observed output:

```text
PID  COMMAND  COMMAND
1    systemd  /sbin/init
```

### Checking systemd Version

```bash
systemctl --version
```

Observed version:

```text
systemd 255 (255.4-1ubuntu8.18)
```

---

## 3. Listing Linux Services

### List Loaded Service Units

```bash
systemctl list-units --type=service
```

This command displays loaded service units and their current states.

### Understanding Service States

| State | Meaning |
|---|---|
| loaded | Unit configuration has been loaded |
| active | Unit is in an active state |
| running | Service process is currently running |
| exited | Service completed its task |
| failed | Service encountered a failure |
| enabled | Configured to start automatically |
| disabled | Not configured for automatic startup |

### List Installed Service Unit Files

```bash
systemctl list-unit-files --type=service
```

This command displays installed service unit files and their enablement states.

**Important Difference:**

- `list-units` displays loaded units and their current runtime states.
- `list-unit-files` displays installed unit files and their enablement configuration.

---

## 4. Checking Service Status

I used the cron service to practice service inspection.

### Check Service Status

```bash
systemctl status cron
```

Important information displayed:

- Service description.
- Loaded configuration file.
- Enablement state.
- Current active state.
- Main process ID.
- Memory usage.
- CPU usage.
- Control group information.
- Recent service logs.

### Check Whether a Service Is Active

```bash
systemctl is-active cron
```

Observed output:

```text
active
```

This confirms that the cron service was running.

### Check Whether a Service Is Enabled

```bash
systemctl is-enabled cron
```

Observed state:

```text
enabled
```

This means cron is configured to start automatically during system startup.

**Important Difference:**

- `is-active` checks the current runtime state.
- `is-enabled` checks the automatic startup configuration.

---

## 5. Managing Linux Services with systemctl

The `systemctl` command is used to manage services controlled by systemd.

### Start a Service

```bash
sudo systemctl start SERVICE
```

Starts a service.

### Stop a Service

```bash
sudo systemctl stop SERVICE
```

Stops a currently running service.

Stopping a service does not automatically disable its startup configuration.

### Restart a Service

```bash
sudo systemctl restart SERVICE
```

Stops and starts the service again.

This is commonly used after making configuration changes that require a restart.

### Reload a Service

```bash
sudo systemctl reload SERVICE
```

Requests the service to reload its configuration without a full restart, if the service supports reload.

### Important Difference

| Command | Purpose |
|---|---|
| start | Starts a service |
| stop | Stops a service |
| restart | Stops and starts a service again |
| reload | Reloads service configuration if supported |

Note: Replace `SERVICE` with the actual service name.

---

## 6. Enable and Disable Services

Service runtime state and startup configuration are different concepts.

### Enable Automatic Startup

```bash
sudo systemctl enable SERVICE
```

Configures the service to start automatically during system startup.

### Disable Automatic Startup

```bash
sudo systemctl disable SERVICE
```

Removes its automatic startup configuration.

Disabling a service does not necessarily stop it immediately.

### Enable and Start Immediately

```bash
sudo systemctl enable --now SERVICE
```

Performs both operations:

1. Enables automatic startup.
2. Starts the service immediately.

### Disable and Stop Immediately

```bash
sudo systemctl disable --now SERVICE
```

Performs both operations:

1. Disables automatic startup.
2. Stops the service immediately.

---

## 7. Checking Failed Services

Service failures are important when troubleshooting production Linux systems.

Command:

```bash
systemctl --failed
```

Observed output:

```text
0 loaded units listed.
```

This indicated that systemd had no failed units listed at the time of inspection.

---

## 8. Understanding Linux System Logs with journalctl

`journalctl` is used to inspect logs collected by the systemd journal.

Logs help administrators investigate:

- Service startup failures.
- Runtime errors.
- Service activity.
- System events.
- Troubleshooting information.

### View All Logs for a Service

```bash
journalctl -u cron
```

The `-u` option filters logs by a specific systemd unit.

### View the Latest 10 Log Entries

```bash
journalctl -u cron -n 10
```

Displays the latest 10 entries for the cron service.

### Follow Logs in Real Time

```bash
journalctl -u cron -f
```

The `-f` option follows new log entries as they arrive.

Press `Ctrl + C` to exit follow mode.

### Filter Logs by Time

```bash
journalctl -u cron --since "1 hour ago"
```

Displays logs from the last hour.

Another example:

```bash
journalctl -u cron --since today
```

### Filter Error Logs

```bash
journalctl -u cron -p err
```

Displays error-priority logs and more severe priority levels.

### Understanding Log Priority Levels

| Priority | Level |
|---|---|
| 0 | Emergency |
| 1 | Alert |
| 2 | Critical |
| 3 | Error |
| 4 | Warning |
| 5 | Notice |
| 6 | Informational |
| 7 | Debug |

---

## 9. Understanding Cgroups

Control Groups (cgroups) are a Linux kernel feature used to organize processes and manage resource usage.

They help control resources such as:

- CPU
- Memory
- I/O

In the cron service status output, I observed:

```text
CGroup: /system.slice/cron.service
```

Cgroups are important foundational concepts for understanding Docker containers and Kubernetes resource management.

---

## 10. Practical Exercises Completed

During this learning session, I completed the following practical exercises:

- Identified systemd as PID 1.
- Checked the installed systemd version.
- Listed loaded Linux services.
- Inspected the cron service.
- Checked service runtime status.
- Checked automatic startup configuration.
- Learned start, stop, restart, and reload operations.
- Explored enable and disable operations.
- Checked failed service units.
- Inspected service logs using journalctl.
- Filtered logs using time and priority options.
- Practiced real-time log monitoring.
- Explored Linux cgroups.

---

## 11. Important Commands Reference

| Command | Description |
|---|---|
| `systemctl --version` | Displays systemd version |
| `systemctl list-units --type=service` | Lists loaded services |
| `systemctl list-unit-files --type=service` | Lists installed service files |
| `systemctl status cron` | Displays cron service status |
| `systemctl is-active cron` | Checks runtime state |
| `systemctl is-enabled cron` | Checks startup configuration |
| `systemctl --failed` | Lists failed units |
| `systemctl start SERVICE` | Starts a service |
| `systemctl stop SERVICE` | Stops a service |
| `systemctl restart SERVICE` | Restarts a service |
| `systemctl reload SERVICE` | Reloads service configuration |
| `systemctl enable SERVICE` | Enables automatic startup |
| `systemctl disable SERVICE` | Disables automatic startup |
| `journalctl -u cron` | Displays cron logs |
| `journalctl -u cron -n 10` | Displays latest 10 entries |
| `journalctl -u cron -f` | Follows logs in real time |
| `journalctl -u cron --since "1 hour ago"` | Filters logs by time |
| `journalctl -u cron -p err` | Filters error and higher-priority logs |

---

## 12. Key Takeaways

Through Day 05, I developed a foundational understanding of Linux service management and system logging.

Key takeaways:

1. systemd manages system initialization and services.
2. Linux services usually operate as background processes.
3. `systemctl` provides service management capabilities.
4. Runtime state and startup configuration are different.
5. `journalctl` helps investigate service activity and errors.
6. Cgroups provide resource management capabilities for processes.

These concepts are essential foundations for working with production Linux servers, Docker, CI/CD pipelines, and Kubernetes.

---

## 13. Learning Environment

- **Journey:** 180 Days of DevOps & DevSecOps
- **Day:** 05
- **Topic:** Linux Services & systemd
- **OS:** Ubuntu 24.04 LTS
- **Environment:** WSL2
- **Service Manager:** systemd 255
- **Shell:** Bash

**Status: Day 05 Completed**

Next: Day 06 – Linux Networking Fundamentals.
