[CmdletBinding()]
param()

$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem
$uptime = (Get-Date) - $os.LastBootUpTime

[pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    Manufacturer = $cs.Manufacturer
    Model        = $cs.Model
    RAM_GB       = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
    FreeRAM_GB   = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
    OS           = $os.Caption
    UptimeDays   = [math]::Round($uptime.TotalDays, 2)
    LastBoot     = $os.LastBootUpTime
} | Format-List
