
# Linux Incident Health Snapshot

## Project Overview

Linux Incident Health Snapshot is a Bash-based system administration project that collects important Linux server health information into a single report.

It helps administrators gather basic system information during initial incident investigation.

## Features

- System uptime and load information
- Memory usage
- Running processes
- Disk usage
- Largest files and directories under `/var`
- Listening network ports
- Execution summary with successful and failed checks

## Technologies Used

- Linux
- Bash Shell Scripting
- Linux command-line utilities

## Project Structure

```text
incident-health-snapshot/
├── health-check.sh
├── .gitignore
├── README.md
└── sample-report/
    └── health-report.txt
```

## How to Run

Make the script executable:

```bash
chmod +x health-check.sh
```

Run the script:

```bash
./health-check.sh
```

To specify a custom report location:

```bash
./health-check.sh /tmp/health-report.txt
```

## View the Generated Report

```bash
cat /tmp/health-report.txt
```

## Learning Outcomes

- Practiced Bash scripting
- Used Linux system administration commands
- Collected system health information
- Generated a diagnostic report
- Practiced basic error handling

## Project Scope

This is a one-time diagnostic snapshot. It does not provide continuous monitoring, automated alerting, or automatic incident remediation.
