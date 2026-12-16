# DNS and TCP connectivity troubleshooting

This newly prepared AI-assisted PowerShell utility is a companion to the academic endpoint case study, not an original lab artifact. Windows runtime testing is pending.

## When to use it

Use it when a user reports a service is unavailable and you need to distinguish hostname resolution from a TCP connection failure. Test only a service you are authorized to access. No configuration changes, credentials, external uploads or port ranges are required.

## Requirements and usage

Windows PowerShell 5.1 or PowerShell on Windows with the DnsClient and NetTCPIP modules. From the repository root, using a PowerShell session:

```powershell
.\scripts\Test-ServiceConnectivity.ps1 -Target 'server.example.test' -Port 443
```

Replace the example hostname and port with an approved service endpoint. The example domain is illustrative, not a real service. For a known destination IP, supply it directly to skip DNS resolution.

## Interpreting results

| DNS | TCP | Next step |
| --- | --- | --- |
| Failed / no address | Not tested | Check the hostname, DNS client configuration and authorized resolver. |
| Resolved | Failed or unreachable | Check routing, destination service/listener and applicable firewall policies. A failed test alone does not establish the cause. |
| Resolved | Connected | Check application-specific health, TLS and authentication separately. |
| Skipped | Connected or failed | Compare with the hostname test; the IP test does not validate DNS. |

The utility reports each returned IP address separately. DNS-only resolution intentionally excludes other name-resolution mechanisms. A successful TCP connection does not prove HTTP, certificates, sign-in or application functionality. Network calls can time out. Review and redact internal addresses and error details before sharing output.

## Validation checklist (pending)

- Authorized local TCP listener: expect a successful TCP connection.
- Approved closed local port: expect a failed connection.
- Nonexistent test hostname: expect no TCP test when DNS fails.
- Known authorized IP: expect DNS skipped.
- Compare results to Resolve-DnsName and Test-NetConnection run independently.

No Windows runtime was available when the utility was prepared. These are proposed tests, not completed results.

[Source script](../scripts/Test-ServiceConnectivity.ps1) · [Endpoint case study](../README.md)
