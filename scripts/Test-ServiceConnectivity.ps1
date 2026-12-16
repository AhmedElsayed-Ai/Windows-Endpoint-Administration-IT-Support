<#
.SYNOPSIS
Checks DNS resolution and TCP connectivity for one authorized service.
.DESCRIPTION
Read-only diagnostic helper; does not change DNS, firewall or network settings.
Requires Windows PowerShell 5.1 or PowerShell on Windows with the DnsClient
and NetTCPIP modules. Run only against an endpoint you are authorized to test.
This is a newly prepared, AI-assisted portfolio utility; Windows runtime
validation is pending. Output may contain internal hostnames or IP addresses.
.EXAMPLE
.\Test-ServiceConnectivity.ps1 -Target 'server.example.test' -Port 443
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string]$Target,
    [ValidateRange(1,65535)]
    [int]$Port = 443
)

foreach ($command in 'Resolve-DnsName', 'Test-NetConnection') {
    if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
        throw "Required Windows command unavailable: $command"
    }
}

$addresses = @()
$dnsStatus = 'Not checked'
$dnsDetail = $null
$parsedIp = $null

if ([System.Net.IPAddress]::TryParse($Target, [ref]$parsedIp)) {
    $addresses = @($parsedIp.ToString())
    $dnsStatus = 'Skipped (IP address supplied)'
} else {
    try {
        $addresses = @(Resolve-DnsName -Name $Target -DnsOnly -ErrorAction Stop |
            Where-Object { $_.IPAddress } |
            Select-Object -ExpandProperty IPAddress -Unique)
        $dnsStatus = if ($addresses.Count -gt 0) { 'Resolved' } else { 'No address returned' }
    } catch {
        $dnsStatus = 'Failed'
        $dnsDetail = $_.Exception.Message
    }
}

if ($addresses.Count -eq 0) {
    [pscustomobject]@{
        Target = $Target
        Port = $Port
        DNS = $dnsStatus
        DNSDetail = $dnsDetail
        Address = $null
        TCP = 'Not tested'
        Detail = 'Check DNS configuration and the service hostname before continuing.'
    }
    return
}

foreach ($address in $addresses) {
    $tcpStatus = 'Failed or unreachable'
    $detail = 'Check the route, destination listener, service health and applicable firewall rules.'
    try {
        $result = Test-NetConnection -ComputerName $address -Port $Port `
            -InformationLevel Detailed -WarningAction SilentlyContinue -ErrorAction Stop
        if ($result.TcpTestSucceeded) {
            $tcpStatus = 'Connected'
            $detail = 'TCP connection established; application health, TLS and authentication are not verified.'
        }
    } catch {
        $tcpStatus = 'Test error'
        $detail = $_.Exception.Message
    }
    [pscustomobject]@{
        Target = $Target
        Port = $Port
        DNS = $dnsStatus
        DNSDetail = $dnsDetail
        Address = $address
        TCP = $tcpStatus
        Detail = $detail
    }
}
