# Daily IT Troubleshooting Tips — Week 1

A practical learning series by Ahmed Elsayed's technical portfolio, prepared with AI assistance. These are educational diagnostic workflows for authorized systems, not claims of completed production support incidents.

## Day 1 — DNS troubleshooting

**Symptom:** a user can reach a known IP address but cannot resolve the service hostname.

1. Confirm the exact hostname and whether one or multiple users are affected.
2. Review the local DNS settings with `Get-DnsClientServerAddress`.
3. Run `Resolve-DnsName -Name 'server.example.test' -DnsOnly` with the real approved hostname substituted.
4. Compare the result with an approved working client and the expected service record.
5. Verify application access after an authorized correction. Do not change DNS servers blindly.

[DNS and TCP diagnostic guide](dns-tcp-troubleshooting.md)

## Day 2 — Active Directory sign-in and Group Policy

**Symptom:** a domain user cannot sign in or an expected policy is missing.

Check the exact error, network connectivity, domain DNS, time synchronization and domain-controller discovery. For an accessible Windows session, `gpresult /r` can help distinguish computer and user policy scope. Do not reset an account or modify a GPO without authorization. Verify the intended sign-in or policy behavior with the affected user.

[Windows Server infrastructure case study](https://github.com/AhmedElsayed-Ai/Enterprise-Windows-Server-Infrastructure-Lab) · [GPO validation evidence](group-policy-validation.md)

## Day 3 — Windows network connectivity

**Symptom:** a service is unavailable even though the computer has a network connection.

Use `Get-NetIPConfiguration` to review addresses and gateways, then `Test-NetConnection -ComputerName 'server.example.test' -Port 443` against the actual authorized target and port. A failed TCP test does not independently prove a firewall problem; a successful test does not verify authentication, TLS or application health.

[Cisco network lab](https://github.com/AhmedElsayed-Ai/Cisco-Network-Infrastructure-Lab)

## Day 4 — Read-only PowerShell diagnostics

**Symptom:** a slow or unavailable Windows application may have storage or service dependencies.

Check free capacity and named service state before considering any intervention. Low capacity thresholds depend on workload; a stopped demand-start service may be normal. Record evidence, prioritize impact and obtain authorization before remediation.

[PowerShell IT support toolkit](it-support-toolkit.md) — Windows runtime validation of these AI-assisted helpers remains pending.

## Day 5 — Wazuh SIEM availability

**Symptom:** the Wazuh dashboard is unavailable.

Separate network reachability, dashboard service, indexer availability, security initialization and authentication. Inspect relevant service status and logs on the authorized lab host; preserve existing data before disruptive changes. Verify dashboard login and enrolled-agent connectivity separately. A restored dashboard does not establish historical data recovery.

[Wazuh SIEM case study](https://github.com/AhmedElsayed-Ai/Wazuh-SIEM-Security-Monitoring-Lab)

## Troubleshooting checklist

- Clarify the symptom, affected users and business impact.
- Collect evidence and establish the expected behavior.
- Isolate dependencies before changing anything.
- Apply only approved changes with a recovery plan.
- Verify the original symptom and document outstanding issues.
- Redact sensitive data before sharing screenshots or diagnostic output.

[Portfolio](https://github.com/AhmedElsayed-Ai) · [LinkedIn](https://www.linkedin.com/in/ahmed-elsayed-54b54214b/)
