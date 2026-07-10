# PowerShell Ops Toolkit


## Toolkit map

```text
scripts/
  Get-HostHealth.ps1
  Get-DiskReport.ps1
  Get-ErrorEvents.ps1
  Restart-WindowsServiceSafe.ps1
  Get-RemoteInventory.ps1  (WinRM template)
```

**Stack skill:** `PowerShell` · `Windows Server` · day-2 operations

Practical scripts for Windows / hybrid infrastructure work:
- service health report
- disk space report
- event log triage
- IIS / service restart helper
- remote inventory via WinRM (template)

## Examples
```powershell
./scripts/Get-HostHealth.ps1
./scripts/Get-DiskReport.ps1 -ThresholdGB 10
./scripts/Get-ErrorEvents.ps1 -Hours 24
./scripts/Restart-WindowsServiceSafe.ps1 -Name 'Spooler'
```

## What employer sees
PowerShell automation style, safety checks, structured output, ops runbook mindset.

## Screenshots / how it looks

> Diagrams above show architecture. Run the stack locally and attach UI screenshots here if needed:
> - `docs/screenshots/` folder (optional)
> - keep secrets out of screenshots
