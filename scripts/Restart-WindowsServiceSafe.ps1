[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [string]$Name
)

$svc = Get-Service -Name $Name -ErrorAction Stop
Write-Host "Service: $($svc.Name) Status=$($svc.Status)"

if ($PSCmdlet.ShouldProcess($Name, "Restart service")) {
    Restart-Service -Name $Name -Force -ErrorAction Stop
    Start-Sleep -Seconds 2
    $after = Get-Service -Name $Name
    if ($after.Status -ne 'Running') {
        throw "Service $Name is not running after restart (status=$($after.Status))"
    }
    Write-Host "OK: $Name is Running"
}
