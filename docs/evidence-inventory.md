# Original evidence inventory — May 2026

Reviewed 18 text exports across the DC01 and WKSTN01 submission archives. Public summaries omit actual account names, domain names, unique identifiers, raw policy dumps and full firewall rules.

| Source | Observed evidence |
| --- | --- |
| DC01 file1 | Primary domain controller, OS build 17763, default domain and domain controllers policies applied, May 29 RSoP. |
| DC01 file2 | Eastern Time, daylight saving supported. |
| DC01 file3 | Domain, Private and Public firewall profiles all disabled. No subsequent remediation recorded. |
| DC01 file4 | Two Hyper-V adapters, private and external; external gateway and loopback DNS. |
| DC01 file5 | Active private DHCP scope 172.16.0.0/24, pool .100–.200, eight-day lease. |
| DC01 file6 | One enabled x64 Windows 10 boot image (build 19041). |
| DC01 file7 | One enabled, staged Windows 10 Pro installation image (build 19041), no unattend file. |
| DC01 file8 | Domain Controllers and Marketing OUs, both with policy links. |
| WKSTN01 file9 | Member workstation, build 26200, Marketing OU; May 28 computer and user RSoP. Default Domain Policy applied to computer; Marketing Lockdown applied to user, NoControlPanel enabled. |
| WKSTN01 file10 | Eastern Time, daylight saving supported. |
| WKSTN01 file11 | External Hyper-V adapter, DNS pointing at DC01 external address, same default gateway as DC01. |
| WKSTN01 file12 | Two reported installed product entries: KB5001716 and Microsoft Update Health Tools; not complete patch inventory. |
| WKSTN01 file13 | SMB share, named lab user Full permission, manual caching; command successful. |
| WKSTN01 file14 | NTFS ACL export successfully processed one folder; named lab user Full, inherited Administrators/SYSTEM Full, Users Read/Execute, Authenticated Users Modify. |
| WKSTN01 file15 | Restore point recorded May 28, description Before Lab Changes, sequence 1. |
| WKSTN01 file16 | 625 firewall rule records counted, 370 enabled. WinRM HTTP inbound allow rule enabled for Domain/Private, corresponding Public rule disabled. This is rule inventory, not proof profiles are enabled or packets pass. |
| WKSTN01 file17 | WS-Management identity response, Microsoft stack 3.0. Authentication or remote session execution not established. |
| WKSTN01 file18 | EFS listing marks one file encrypted; new files in directory not automatically encrypted. |

No service desk ticket transcripts, end-to-end PXE deployment evidence, actual restore operation, effective access test with multiple identities or subsequent firewall remediation evidence are included. The diagnostic scenarios are proposed validation exercises, not fabricated incidents.
