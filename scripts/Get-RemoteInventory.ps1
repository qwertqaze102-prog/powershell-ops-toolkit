[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string[]]$ComputerName
)

# Template for WinRM inventory. Requires configured remoting and credentials.
foreach ($pc in $ComputerName) {
    try {
        Invoke-Command -ComputerName $pc -ScriptBlock {
            [pscustomobject]@{
                ComputerName = $env:COMPUTERNAME
                OS           = (Get-CimInstance Win32_OperatingSystem).Caption
                LastBoot     = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
                ServicesNotRunning = @(Get-Service | Where-Object { $_.StartType -eq 'Automatic' -and $_.Status -ne 'Running' } | Select-Object -ExpandProperty Name)
            }
        } -ErrorAction Stop
    }
    catch {
        [pscustomobject]@{
            ComputerName = $pc
            Error        = $_.Exception.Message
        }
    }
}
