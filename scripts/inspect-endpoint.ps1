# Read-only endpoint diagnostic reference assembled for the portfolio.
# Not an original executed script; not tested on the lab.
# Run only on an authorized Windows endpoint. Output may contain sensitive data.
$ErrorActionPreference = 'Continue'
Get-NetIPConfiguration
Get-DnsClientServerAddress -AddressFamily IPv4
Get-NetConnectionProfile
Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction
Get-NetFirewallRule -DisplayGroup 'Windows Remote Management' -ErrorAction SilentlyContinue |
    Select-Object DisplayName, Enabled, Profile, Direction, Action
Get-Service -Name WinRM, W32Time -ErrorAction SilentlyContinue
w32tm /query /status
gpresult /r /scope computer
gpresult /r /scope user
Get-SmbShare | Select-Object Name, Path
# Supply an authorized local lab folder explicitly for permission review:
# Get-Acl -LiteralPath 'C:\LabShare' | Format-List
# Get-SmbShareAccess -Name 'LabShare'
# cipher /c 'C:\LabShare\example.txt'
if (Get-Command Get-ComputerRestorePoint -ErrorAction SilentlyContinue) {
    Get-ComputerRestorePoint
}
# Test-WSMan -ComputerName <authorized-lab-host>
# Review/redact outputs before sharing.
