# Linux System Monitoring, Process Management and Automation

Monitoring, process management, resource analysis, and basic automation on an Ubuntu Server environment using standard Linux administration tools, Bash scripting, and cron.

The project focuses on understanding how Linux exposes system resources and processes, how administrators can adjust or manage them, and how repetitive monitoring tasks can be automated through a scheduled Bash script.

---

## Overview

The environment was implemented on an Ubuntu Server virtual machine running in Oracle VirtualBox.

The project covers several areas of Linux system administration:

- Real-time process monitoring with `top` and `htop`.
- Identification of processes with high CPU and memory usage.
- Process priority adjustment using `renice`.
- Controlled process termination with `kill`.
- Service inspection and management using `systemctl`.
- RAM and swap analysis.
- Disk usage monitoring.
- Bash-based system monitoring.
- Automated execution using `cron`.
- Log generation under `/var/log`.

---

## Architecture

![Linux System Monitoring and Optimization Architecture](images/architecture.png)

The environment follows this general monitoring and automation flow:

```text
Ubuntu Server VM
    │
    ├── Process Monitoring
    │   ├── top
    │   └── htop
    │
    ├── Process Management
    │   ├── renice
    │   └── kill
    │
    ├── Service Management
    │   └── systemctl
    │
    ├── Resource Monitoring
    │   ├── free -h
    │   ├── swapon --show
    │   └── df -h
    │
    └── Automation
         │
         ▼
       cron
         │
         │ Every hour
         ▼
 /usr/local/bin/monitoreo_sistema.sh
         │
         ▼
 /var/log/monitoreo_sistema.log
```

---

## Technologies and Tools

| Technology / Tool | Purpose |
|---|---|
| Ubuntu Server | Linux server environment |
| Oracle VirtualBox | Local virtualization environment |
| `top` | Real-time process and resource monitoring |
| `htop` | Interactive process monitoring |
| `renice` | Modify the niceness of a running process |
| `kill` | Process termination |
| `systemctl` | systemd service management |
| `free` | RAM and swap inspection |
| `swapon` | Active swap verification |
| `df` | Filesystem and disk usage |
| Bash | Monitoring automation |
| cron | Scheduled execution |

---

## Process Monitoring

### top and htop

Both `top` and `htop` were used to observe running processes and resource usage in real time.

```bash
top
htop
```

The monitoring process made it possible to identify changes in CPU and memory usage according to system activity.

Inside `top`, processes were also reviewed by resource consumption:

```text
M → Sort by memory usage
P → Sort by CPU usage
```

---

## Process Priority Management

Linux process priority was explored using the concept of **niceness**.

A higher nice value represents a lower relative CPU scheduling priority.

The project used `renice` to modify the priority of an already running `vim` process:

```bash
sudo renice +5 -p 7899
```

The process nice value changed from:

```text
0 → +5
```

reducing its relative CPU priority.

---

## Process Termination

A controlled test was performed using a non-critical `vim` process.

```bash
sudo kill 7899
```

By default, `kill` sends `SIGTERM`, requesting normal termination of the process.

This allowed process-management commands to be tested without affecting critical system components.

---

## Service Management

System services were inspected using:

```bash
systemctl list-units --type=service
```

This command was used to review service units loaded by systemd and, in its default view, primarily active units.

The `cron` service was temporarily stopped to simulate an administrative maintenance operation:

```bash
sudo systemctl stop cron
```

After verifying that the service was no longer active, it was started again and its operation was confirmed.

This exercise demonstrated basic service lifecycle management through `systemctl`.

---

## Memory and Swap Analysis

RAM and swap usage were inspected using:

```bash
free -h
```

and:

```bash
swapon --show
```

The Ubuntu Server environment already contained an active and persistent swap configuration of approximately:

```text
3.8 GiB
```

Because the existing swap configuration was functioning correctly, it was intentionally left unchanged.

This became an important lesson from the project: system administration does not always require changing an existing configuration when it already satisfies the operational requirement.

---

## Monitoring Automation

One of the main outcomes of the project was the creation of a Bash script that automatically collects basic system information.

The original script used during the implementation is available at:

**[`scripts/monitoreo_sistema.sh`](scripts/monitoreo_sistema.sh)**

The original Spanish file name, output messages, and paths are preserved because they correspond to the implementation shown in the technical evidence.

### Information Collected

The script records:

- execution date and time;
- CPU usage;
- RAM usage;
- swap usage;
- filesystem and disk usage.

The commands used include:

```bash
top -b -n1
free -h
df -h
```

---

## Monitoring Log

The collected information is appended to:

```text
/var/log/monitoreo_sistema.log
```

This creates a simple historical record of system status that can be inspected later for basic monitoring and operational analysis.

---

## Cron Automation

The monitoring script was scheduled using root's crontab:

```bash
sudo crontab -e
```

The configured schedule was:

```cron
0 * * * * /usr/local/bin/monitoreo_sistema.sh
```

This executes the script:

```text
At minute 0
of every hour
every day
```

The use of root's crontab also allowed the script to write directly to `/var/log`.

---

## Validation

The automation was first tested manually:

```bash
sudo /usr/local/bin/monitoreo_sistema.sh
```

The resulting log was then inspected using:

```bash
cat /var/log/monitoreo_sistema.log
```

Multiple entries were successfully recorded, demonstrating that CPU, memory, swap, and disk information was being collected over time.

---

## Implementation Flow

```text
Install monitoring tools
        │
        ▼
Monitor processes
with top / htop
        │
        ▼
Identify resource usage
        │
        ▼
Adjust process priority
with renice
        │
        ▼
Test process termination
with kill
        │
        ▼
Manage services
with systemctl
        │
        ▼
Inspect RAM and swap
        │
        ▼
Create Bash monitoring script
        │
        ▼
Grant execution permissions
        │
        ▼
Schedule script with cron
        │
        ▼
Generate monitoring log
        │
        ▼
Validate recorded entries
```

---

## Technical Report

The complete implementation process, commands, screenshots, observations, and conclusions are documented in the full technical report:

**[View Technical Report](report/linux-system-monitoring-report.pdf)**

The report includes evidence of:

- `top` and `htop` monitoring.
- CPU and memory process sorting.
- Process priority modification.
- Process termination.
- Service management.
- RAM and swap inspection.
- Monitoring script creation.
- Script permissions.
- Cron configuration.
- Generated monitoring logs.

---

## Key Learnings

This project reinforced several Linux system administration concepts:

- Resource usage changes dynamically and should be monitored rather than assumed.
- Process priority can be adjusted without terminating the process.
- Critical and non-critical processes should be distinguished before performing administrative actions.
- systemd services can be inspected and managed through `systemctl`.
- Existing system configurations should be evaluated before being modified.
- Swap is useful as virtual memory but is considerably slower than RAM.
- Bash scripts can automate repetitive administration and monitoring tasks.
- cron provides a simple mechanism for recurring Linux automation.
- Monitoring logs provide basic historical visibility into system behavior.

One of the main lessons from the project was that Linux administration often requires adapting instructions to the actual state and capabilities of the environment rather than following a procedure mechanically.

---

## Repository Structure

```text
linux-system-monitoring-automation/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── scripts/
│   └── monitoreo_sistema.sh
│
├── report/
│   └── linux-system-monitoring-report.pdf
│
└── images/
    └── architecture.png
```

---

## Project Status

**Completed**

The project successfully demonstrated Linux process monitoring, resource management, service administration, swap inspection, and automated system monitoring using Bash and cron.
