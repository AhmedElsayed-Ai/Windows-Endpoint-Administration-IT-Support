<#
.SYNOPSIS
Reports free space on local fixed drives without changing the system.
.DESCRIPTION
AI-assisted portfolio utility. Requires Windows and CIM cmdlets.
Runtime testing on Windows is pending. Review output before sharing.
.EXAMPLE
.\Get-DiskSpaceSummary.ps1 -WarningPercent 15 -CriticalPercent 5
#>
[CmdletBinding()]
param(
    [ValidateRange(0,100)][double]$WarningPercent = 15,
    [ValidateRange(0,100)][double]$CriticalPercent = 5
)
if ($CriticalPercent -gt $WarningPercent) {
    throw 'CriticalPercent must not exceed WarningPercent.'
}
Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType = 3' -ErrorAction Stop |
    ForEach-Object {
        if ($null -ne $_.Size -and $_.Size -gt 0 -and $null -ne $_.FreeSpace) {
            $percent = 100.0 * $_.FreeSpace / $_.Size
            $status = if ($percent -le $CriticalPercent) { 'Critical' }
                elseif ($percent -le $WarningPercent) { 'Warning' }
                else { 'OK' }
            [pscustomobject]@{
                Drive = $_.DeviceID
                SizeGiB = [math]::Round($_.Size / 1GB, 2)
                FreeGiB = [math]::Round($_.FreeSpace / 1GB, 2)
                FreePercent = [math]::Round($percent, 2)
                Status = $status
            }
        } else {
            [pscustomobject]@{
                Drive = $_.DeviceID
                SizeGiB = $null
                FreeGiB = $null
                FreePercent = $null
                Status = 'Unknown'
            }
        }
    }
