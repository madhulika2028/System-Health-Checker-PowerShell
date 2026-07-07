#=========================================================
#           SYSTEM HEALTH CHECKER
#=========================================================

Clear-Host

$computerName = $env:COMPUTERNAME
$date = Get-Date
$reportTime = $date.ToString("dd-MM-yyyy HH:mm:ss")

Write-Host ""
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "          SYSTEM HEALTH REPORT" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Cyan

Write-Host ""
Write-Host "Computer Name : $computerName"
Write-Host "Generated On  : $reportTime"

#=========================================================
# Operating System
#=========================================================

$os = Get-CimInstance Win32_OperatingSystem

Write-Host ""
Write-Host "------------ Operating System -----------------" -ForegroundColor Yellow

Write-Host "OS Name       :" $os.Caption
Write-Host "Version       :" $os.Version

#=========================================================
# System Uptime
#=========================================================

$uptime = (Get-Date) - $os.LastBootUpTime

Write-Host "Uptime        :" "$($uptime.Days) Days $($uptime.Hours) Hours"

#=========================================================
# CPU Usage
#=========================================================

$cpu = Get-Counter '\Processor(_Total)\% Processor Time'

$cpuUsage = [math]::Round($cpu.CounterSamples.CookedValue,2)

Write-Host ""
Write-Host "------------ CPU ------------------------------" -ForegroundColor Yellow

Write-Host "CPU Usage     : $cpuUsage %"

#=========================================================
# RAM Usage
#=========================================================

$totalRAM = [math]::Round($os.TotalVisibleMemorySize/1MB,2)
$freeRAM = [math]::Round($os.FreePhysicalMemory/1MB,2)
$usedRAM = [math]::Round($totalRAM-$freeRAM,2)

Write-Host ""
Write-Host "------------ Memory ---------------------------" -ForegroundColor Yellow

Write-Host "Total RAM     : $totalRAM GB"
Write-Host "Used RAM      : $usedRAM GB"
Write-Host "Free RAM      : $freeRAM GB"

#=========================================================
# Top CPU Processes
#=========================================================

$topCPU = Get-Process |
Sort-Object CPU -Descending |
Select-Object -First 5 ProcessName,
@{
Name="CPU Time"
Expression={[math]::Round($_.CPU,2)}
}

Write-Host ""
Write-Host "------------ Top CPU Processes ----------------" -ForegroundColor Yellow

$topCPU | Format-Table -AutoSize

#=========================================================
# Top Memory Processes
#=========================================================

$topMemory = Get-Process |
Sort-Object PM -Descending |
Select-Object -First 5 ProcessName,
@{
Name="Memory(GB)"
Expression={[math]::Round($_.PM/1GB,2)}
}

Write-Host ""
Write-Host "------------ Top Memory Processes -------------" -ForegroundColor Yellow

$topMemory | Format-Table -AutoSize

#=========================================================
# Services
#=========================================================

$running = (Get-Service | Where-Object {$_.Status -eq "Running"}).Count

$stopped = (Get-Service | Where-Object {$_.Status -eq "Stopped"}).Count

Write-Host ""
Write-Host "------------ Services -------------------------" -ForegroundColor Yellow

Write-Host "Running Services : $running" -ForegroundColor Green

Write-Host "Stopped Services : $stopped" -ForegroundColor Red

#=========================================================
# Drive Information
#=========================================================

Write-Host ""
Write-Host "------------ Drive Information ----------------" -ForegroundColor Yellow

$driveReport = foreach($drive in Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3")
{
    $total = [math]::Round($drive.Size/1GB,2)
    $free = [math]::Round($drive.FreeSpace/1GB,2)
    $used = [math]::Round($total-$free,2)
    $percent = [math]::Round(($used/$total)*100,2)

    [PSCustomObject]@{

        Drive=$drive.DeviceID
        TotalGB=$total
        UsedGB=$used
        FreeGB=$free
        UsagePercent="$percent %"

    }
}

$driveReport | Format-Table -AutoSize

#=========================================================
# Network
#=========================================================

Write-Host ""
Write-Host "------------ Network --------------------------" -ForegroundColor Yellow

$ip = Get-NetIPAddress -AddressFamily IPv4 |
Where-Object {$_.IPAddress -notlike "169.*"} |
Select-Object -First 1

Write-Host "IPv4 Address : $($ip.IPAddress)"

#=========================================================
# Internet Check
#=========================================================

Write-Host ""
Write-Host "------------ Internet -------------------------" -ForegroundColor Yellow

if(Test-Connection google.com -Count 1 -Quiet)
{
    Write-Host "Internet Status : Connected" -ForegroundColor Green
}
else
{
    Write-Host "Internet Status : Not Connected" -ForegroundColor Red
}


#=========================================================

# Create System Summary
$summary = [PSCustomObject]@{
    ComputerName     = $computerName
    ReportTime       = $reportTime
    OperatingSystem  = $os.Caption
    CPUUsagePercent  = $cpuUsage
    TotalRAMGB       = $totalRAM
    UsedRAMGB        = $usedRAM
    FreeRAMGB        = $freeRAM
    RunningServices  = $running
    StoppedServices  = $stopped
    InternetStatus   = if(Test-Connection google.com -Count 1 -Quiet){"Connected"}else{"Disconnected"}
}

# Export Summary Report
$summary | Export-Csv ".\SystemSummary.csv" -NoTypeInformation

# Export Drive Report
$driveReport | Export-Csv ".\DriveReport.csv" -NoTypeInformation

Write-Host ""
Write-Host "Reports Saved Successfully!" -ForegroundColor Green
Write-Host "1. SystemSummary.csv" -ForegroundColor Cyan
Write-Host "2. DriveReport.csv" -ForegroundColor Cyan
Write-Host "     REPORT GENERATED SUCCESSFULLY" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Cyan