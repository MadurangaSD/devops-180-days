+
# Day 04 - Linux Process Management

## Overview

Today I learned Linux Process Management and how to monitor, control, and manage running processes.

## Learning Objectives

- Understand Linux processes.
- Identify processes using PID and PPID.
- Monitor processes using `ps`, `top`, and `htop`.
- Understand foreground and background processes.
- Manage shell jobs using `jobs`, `bg`, and `fg`.
- Understand Linux signals.
- Terminate processes safely.
- Manage process scheduling priority using `nice` and `renice`.

## 1. What is a Process?

A process is an instance of a running program.

Every process has a unique Process ID (PID).

- PID: Unique identifier of a process.
- PPID: Process ID of the parent process.

Useful commands:

```bash
ps aux
ps -p PID -o pid,ppid,stat,comm
pstree -p
```

## 2. Monitoring Processes

### ps

Displays information about running processes.

```bash
ps aux
ps -p PID -o pid,ppid,stat,comm
```

### top

Displays real-time process and system resource information.

```bash
top
```

Useful shortcuts:

- `P`: Sort by CPU usage.
- `M`: Sort by memory usage.
- `q`: Quit.

### htop

An interactive process monitoring tool.

```bash
htop
```

## 3. Foreground and Background Processes

A foreground process occupies the terminal until it finishes or is interrupted.

A background process runs without blocking the terminal.

```bash
sleep 500 &
jobs -l
```

- `&`: Starts a process in the background.
- `jobs -l`: Lists shell jobs with their PIDs.

### Job Control

- `Ctrl + Z`: Suspends a foreground process.
- `bg`: Resumes a suspended job in the background.
- `fg`: Brings a job to the foreground.
- `Ctrl + C`: Sends SIGINT to interrupt a foreground process.

## 4. Linux Process Signals

Signals allow processes to receive instructions from the operating system or other processes.

| Signal | Number | Purpose |
|---|---:|---|
| SIGINT | 2 | Interrupt a process |
| SIGKILL | 9 | Forcefully terminate a process |
| SIGTERM | 15 | Request graceful termination |
| SIGTSTP | 20 | Suspend a process |

Examples:

```bash
kill -15 PID
kill -9 PID
kill PID
```

`kill` sends SIGTERM by default.

Best practice: Try SIGTERM before using SIGKILL.

## 5. Process Priority

Linux uses nice values to influence CPU scheduling preference.

Nice values range from -20 to 19.

- `-20`: Highest scheduling preference.
- `0`: Default nice value.
- `19`: Lowest scheduling preference.

### nice

Starts a process with a specified nice value.

```bash
nice -n 10 sleep 500 &
```

### renice

Changes the nice value of an existing process.

```bash
renice 15 -p PID
```

Verify the nice value:

```bash
ps -p PID -o pid,ni,pri,stat,comm
```

## 6. Practical Exercises

During this lesson, I completed the following exercises:

1. Inspected process information using `ps`.
2. Explored process relationships using `pstree`.
3. Monitored system processes using `top` and `htop`.
4. Started background processes using `&`.
5. Managed jobs using `jobs`, `bg`, and `fg`.
6. Suspended processes using `Ctrl + Z`.
7. Terminated processes using SIGTERM and SIGKILL.
8. Managed process priority using `nice` and `renice`.

## Key Takeaways

- Every running process has a PID.
- PPID identifies the parent process.
- `ps`, `top`, and `htop` help monitor processes.
- Background jobs allow commands to run without blocking the terminal.
- SIGTERM should generally be preferred over SIGKILL.
- Nice values influence CPU scheduling preference.

## Conclusion

Day 04 improved my understanding of Linux Process Management, process monitoring, job control, signals, and scheduling priority.

These skills are essential for Linux administration, server troubleshooting, and DevOps engineering.
