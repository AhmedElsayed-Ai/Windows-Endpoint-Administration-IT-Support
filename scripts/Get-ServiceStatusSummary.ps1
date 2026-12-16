<#
.SYNOPSIS
Reports the status and configured startup mode of selected local services.
.DESCRIPTION
Read-only Windows PowerShell reference, prepared with AI assistance.
Runtime validation is pending. Does not restart or reconfigure services.
.EXAMPLE
.\Get-ServiceStatusSummary.ps1 -Name 'Dnscache','W32Time','WinRM'
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string[]]$Name
)
$services = @(Get-CimInstance -ClassName Win32_Service -ErrorAction Stop)
foreach ($serviceName in $Name) {
    $match = $services | Where-Object { $_.Name -eq $serviceName } | Select-Object -First 1
    if ($null -eq $match) {
        [pscustomobject]@{
            Name = $serviceName
            State = 'Not found'
            StartMode = $null
            ExitCode = $null
        }
    } else {
        [pscustomobject]@{
            Name = $match.Name
            State = $match.State
            StartMode = $match.StartMode
            ExitCode = $match.ExitCode
        }
    }
}
