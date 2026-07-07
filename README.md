# System Health Checker using PowerShell

## Project Overview

The **System Health Checker** is a PowerShell automation script that monitors the health of a Windows system by collecting essential system information. It provides a quick overview of system performance, including CPU usage, memory usage, disk utilization, running services, and network status.

The script displays the information in the PowerShell console and exports reports in CSV format for future reference.

---

## Features

- Displays Computer Name and Report Generation Time
- Retrieves Operating System Information
- Calculates System Uptime
- Monitors CPU Usage
- Displays RAM Usage (Total, Used, Free)
- Lists Top 5 CPU-consuming Processes
- Lists Top 5 Memory-consuming Processes
- Counts Running and Stopped Windows Services
- Displays Drive Information (Total, Used, Free, Usage Percentage)
- Retrieves IPv4 Address
- Checks Internet Connectivity
- Generates CSV Reports

---

## Technologies Used

- PowerShell
- Windows PowerShell Cmdlets
- WMI / CIM
- CSV Export

---

## Project Structure

```
System-Health-Checker-PowerShell/
│
├── SystemHealthChecker.ps1
├── README.md
├── SystemSummary.csv
├── DriveReport.csv
└── screenshots/
    ├── output.png
    ├── system-summary.png
    └── drive-report.png
```

---

## How to Run

1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/System-Health-Checker-PowerShell.git
```

2. Navigate to the project folder

```powershell
cd System-Health-Checker-PowerShell
```

3. Run the script

```powershell
.\SystemHealthChecker.ps1
```

---

## Sample Output

The script displays:

- System Information
- CPU Usage
- RAM Usage
- Top Processes
- Service Status
- Drive Information
- Network Details
- Internet Connectivity

It also generates:

- SystemSummary.csv
- DriveReport.csv

---

## Screenshots

### Console Output

![Console Output](screenshots/output.png)

### System Summary Report

![System Summary](screenshots/system-summary.png)

### Drive Report

![Drive Report](screenshots/drive-report.png)

---

## Learning Outcomes

This project helped me learn:

- PowerShell scripting
- Windows system administration
- Process and service management
- Working with WMI/CIM
- Data formatting and reporting
- CSV file generation
- Automation using PowerShell

---

## Future Enhancements

- HTML Report Generation
- Email Notifications
- Scheduled Execution using Windows Task Scheduler
- Performance Trend Analysis
- Automatic Low Disk Space Alerts

---

## Author

**Madhulika B**

GitHub: https://github.com/madhulika2028
