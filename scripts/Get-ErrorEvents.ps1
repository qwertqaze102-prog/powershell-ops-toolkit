[CmdletBinding()]
param(
    [int]$Hours = 24,
    [int]$Top = 20
)

$since = (Get-Date).AddHours(-1 * $Hours)
Get-WinEvent -FilterHashtable @{
    LogName = 'System', 'Application'
    Level   = 2, 3   # Error, Warning
    StartTime = $since
} -ErrorAction SilentlyContinue |
    Select-Object -First $Top TimeCreated, Id, LevelDisplayName, ProviderName, Message |
    Format-List
