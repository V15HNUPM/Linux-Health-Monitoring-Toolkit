# Linux Health Monitoring Toolkit

A lightweight Bash-based system monitoring tool that provides a quick overview of the health and status of a Linux machine.

The toolkit collects important system information such as CPU usage, memory usage, disk usage, running processes, logged-in users, system services, recent logins, and uptime. It is designed as a beginner-friendly Linux administration project that demonstrates practical Bash scripting and command-line automation.

---

## Features

* View current CPU usage
* View current memory usage
* View disk usage
* Display the top 5 memory-consuming processes
* Display the top 5 CPU-consuming processes
* List currently logged-in users
* Show running services
* Detect failed services
* Display the last 20 login sessions
* Show system uptime
* Generate a complete system health report

---

## Technologies Used

* Bash
* Linux (Ubuntu/Debian/Fedora compatible)
* Core Linux utilities
* Git

---

## Project Structure

```text
linux-health-monitor/
├── monitor.sh
├── README.md
├── LICENSE
├── .gitignore
└── screenshots/
```

---

## Requirements

* Linux operating system
* Bash shell
* `systemctl`
* Standard Linux utilities (`top`, `ps`, `free`, `df`, `awk`, `last`, `who`, `hostname`)

No external dependencies are required.

---

## Installation

Clone the repository:

```bash
git clone https://github.com/V15HNUPM/linux-health-monitor.git
```

Move into the project directory:

```bash
cd linux-health-monitor
```

Make the script executable:

```bash
chmod +x monitor.sh
```

---

## Usage

Generate a complete system report:

```bash
./monitor.sh
```

or

```bash
./monitor.sh full
```

Display only CPU usage:

```bash
./monitor.sh cpu
```

Display only memory usage:

```bash
./monitor.sh memory
```

Display only disk usage:

```bash
./monitor.sh disk
```

---

## Example Output

```text
==============================================
         LINUX SYSTEM HEALTH REPORT
==============================================
Hostname       : ubuntu-server
Kernel Version : 6.8.0
Current User   : pm
Generated At   : Sat Jul 18 12:30:15 IST 2026

CPU Usage
  14.25%

Memory Usage
  42.18%

Disk Usage
  37%

Top 5 Memory Processes
PID USER %MEM COMMAND
...

Top 5 CPU Processes
PID USER %CPU COMMAND
...

Logged In Users
...

Running Services
...

Failed Services
No failed services found.

Last 20 Logins
...

System Uptime
up 3 hours, 42 minutes
==============================================
```

---

## Commands Used

This project makes use of several common Linux administration commands:

| Command     | Purpose            |
| ----------- | ------------------ |
| `top`       | CPU utilization    |
| `free`      | Memory usage       |
| `df`        | Disk usage         |
| `ps`        | Running processes  |
| `who`       | Logged-in users    |
| `systemctl` | Service management |
| `last`      | Login history      |
| `hostname`  | System hostname    |
| `uname`     | Kernel information |
| `uptime`    | System uptime      |
| `awk`       | Text processing    |

---

## Skills Demonstrated

* Bash scripting
* Linux system administration
* Process monitoring
* Memory and CPU analysis
* Disk usage monitoring
* Service management
* Function-based scripting
* Command-line interface (CLI) development
* Shell command automation
* Linux troubleshooting

---

## Future Improvements

* Add colored terminal output
* Export reports to a text file
* Support JSON output
* Display network statistics
* Show CPU temperature (where supported)
* Add email alerts for high resource usage
* Support additional command-line options
* Monitor multiple disks

---

## Screenshots

Store terminal screenshots inside the `screenshots/` directory.

Example:

```text
screenshots/
├── full-report.png
├── cpu-report.png
├── memory-report.png
└── disk-report.png
```

---

## License

This project is licensed under the MIT License.

---

## Author

**Your Name**

GitHub: https://github.com/V15HNUPM
