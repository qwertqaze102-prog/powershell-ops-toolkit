[CmdletBinding()]
param(
    [double]$ThresholdGB = 5
)

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $freeGB = [math]::Round($_.FreeSpace / 1GB, 2)
    $sizeGB = [math]::Round($_.Size / 1GB, 2)
    $usedPct = if ($_.Size -gt 0) { [math]::Round((($_.Size - $_.FreeSpace) / $_.Size) * 100, 1) } else { 0 }
    [pscustomobject]@{
        DeviceID   = $_.DeviceID
        SizeGB     = $sizeGB
        FreeGB     = $freeGB
        UsedPct    = $usedPct
        LowSpace   = ($freeGB -lt $ThresholdGB)
    }
} | Format-Table -AutoSize
