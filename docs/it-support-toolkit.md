# Read-only IT support toolkit

A collection of AI-assisted PowerShell troubleshooting references prepared after the academic lab. Windows runtime testing is pending. These utilities are not production support incidents or original lab evidence.

| Tool | Purpose |
| --- | --- |
| [Test-ServiceConnectivity.ps1](../scripts/Test-ServiceConnectivity.ps1) | Separate DNS resolution from TCP connectivity for an authorized endpoint. |
| [Get-DiskSpaceSummary.ps1](../scripts/Get-DiskSpaceSummary.ps1) | Summarize free space on fixed logical disks with configurable thresholds. |
| [Get-ServiceStatusSummary.ps1](../scripts/Get-ServiceStatusSummary.ps1) | Inspect named local Windows services without restarting them. |

## Examples

From the repository root on Windows, in an authorized PowerShell session:

```powershell
.\scripts\Get-DiskSpaceSummary.ps1 -WarningPercent 15 -CriticalPercent 5
.\scripts\Get-ServiceStatusSummary.ps1 -Name 'Dnscache','W32Time','WinRM'
```

See the [DNS/TCP guide](dns-tcp-troubleshooting.md) for connectivity usage. Use organizationally approved execution policies; do not bypass security controls.

## Interpretation

- Disk thresholds are illustrative, not universal operational standards. Consider absolute free space, growth rate and application requirements. The script never deletes files.
- A stopped service is not necessarily faulty; demand-start or trigger-start services may stop normally. Check dependencies, event logs and expected behavior before proposing changes.
- A successful TCP connection does not establish application health, authorization or TLS validity.

## Proposed acceptance tests (not yet executed)

Compare disk results to Get-CimInstance Win32_LogicalDisk and Windows storage settings. Verify threshold boundaries, invalid threshold ordering and missing capacity data handling. Compare known running, stopped and nonexistent service names with Get-Service and service configuration. Run the connectivity checklist in the companion guide. Review and redact any sensitive output before sharing.

Feedback and reproducible bug reports are welcome through the repository's normal contribution channels.
