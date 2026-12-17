# Windows Endpoint Administration & IT Support

**Ahmed Elsayed · triOS College · Academic lab · May 28–29, 2026**

[Ahmed Elsayed — Personal Website & Technical Portfolio](https://ahmedelsayed-ai.github.io/AhmedElsayed-Ai/)

A Windows domain and workstation administration case study covering endpoint configuration, identity and policy, network services, file access, remote management, recovery preparation, security review and deployment readiness. It complements the later two-server infrastructure lab with a workstation-focused perspective relevant to IT Help Desk and Application Support.

## Project at a glance

| 2 lab machines | 18 original report exports | 625 firewall rule records | 1 restore point |
| :---: | :---: | :---: | :---: |

**Technologies:** Windows Server · Windows client · Hyper-V networking · Active Directory · Group Policy · DNS · DHCP · WDS · SMB · NTFS · EFS · Windows Firewall · WinRM · PowerShell

## Architecture

![Logical domain and endpoint topology](assets/architecture.svg)

| Component | Documented configuration |
| --- | --- |
| DC01 | Primary domain controller; build 17763; external and private Hyper-V adapters |
| WKSTN01 | Domain-member workstation; build 26200; Marketing OU |
| External network | DC external address 192.168.5.26; workstation 192.168.5.28; both use gateway 192.168.5.1 |
| Private deployment network | DC address 172.16.0.1; DHCP scope 172.16.0.0/24 |

The workstation DNS points to the DC external interface. The DC external interface uses loopback DNS. The private interface has no default gateway or DNS server shown. The diagram represents the report snapshot, not a verified physical network or proof of isolation.

## Phase 1 — Active Directory and Group Policy

The DC report identifies a primary domain controller with Default Domain Controllers Policy and Default Domain Policy applied. AD inventory lists two organizational units, Domain Controllers and Marketing, each with a linked GPO.

On May 28, the workstation RSoP identifies a member workstation in the Marketing OU and records both computer and user policy results:

| Policy scope | Observed setting |
| --- | --- |
| Computer | Default Domain Policy applied |
| Account policy | Minimum password length 10; maximum age 30 days; history 24; complexity enabled |
| User | Marketing Lockdown applied |
| Administrative template | NoControlPanel registry policy enabled |

The captured user belongs to local Administrators as well as domain groups. This matters when evaluating least privilege and effective access.

### Configuration-to-endpoint validation

The newly reviewed May screenshots show the enabled Marketing Lockdown GPO, its link to Marketing, the directory objects and the enabled Control Panel restriction. The workstation RSoP records Marketing Lockdown and NoControlPanel; a separate interactive screenshot shows the Windows Restrictions dialog. Together these support the intended user restriction. The dialog alone does not identify the responsible GPO.

![Original endpoint Restrictions dialog — cropped](screenshots/01-control-panel-restriction.png)

[Policy configuration screenshot](screenshots/02-policy-setting.png) · [OU linkage screenshot](screenshots/03-policy-ou-link.png)

[Full GPO evidence chain and support methodology](docs/group-policy-validation.md) · [Structured validation matrix](evidence/group-policy-validation.csv)

This validates one observed restriction, not every Group Policy setting or a resolved professional support incident.

## Phase 2 — Network configuration and deployment

- Both systems report Eastern Standard Time with daylight saving support; actual clock offset and domain time synchronization were not measured.
- The workstation report shows an External Hyper-V adapter, IPv4 address, gateway and DC-hosted DNS.
- The DC has an active private DHCP scope, 172.16.0.100–172.16.0.200, with an eight-day lease.
- WDS inventory lists one enabled x64 Windows 10 boot image and one staged enabled Windows 10 Pro install image, both build 19041. No unattended file is recorded for the install image.

The workstation build differs from the WDS image build. Its deployment history is not established; therefore the portfolio does not claim that this workstation was installed using that image. End-to-end PXE boot and DHCP lease acquisition on the private network are outstanding acceptance tests.

## Phase 3 — File access and permissions

The workstation report records a configured SMB share, manual caching and Full share permission for the named lab user. The NTFS report records the following permissions:

| Principal | NTFS permission |
| --- | --- |
| Named lab user | Full |
| Administrators and SYSTEM | Inherited Full |
| Built-in Users | Inherited Read & Execute |
| Authenticated Users | Inherited Modify |

The ACL command successfully processed one folder with zero processing failures. This is permission inventory, not an access test. Effective network access is governed by both share and NTFS permissions, group membership and the identity used. The broad inherited Modify permission requires review against the intended access policy. Testing with separate non-administrative accounts remains outstanding.

## Phase 4 — Windows endpoint security

### Firewall configuration review

The DC firewall-profile export records Domain, Private and Public as disabled. This is an observed security gap; no later enabled-state evidence or completed remediation was supplied.

The workstation export contains 625 firewall rule records, of which 370 are enabled. The Windows Remote Management HTTP inbound allow rule for Domain/Private is enabled, and the Public equivalent is disabled. This describes stored rule settings, not effective firewall profile state or successful network traffic.

### Encryption and recovery preparation

The EFS listing marks one file encrypted while stating that new files created in the directory will not be encrypted automatically. This distinguishes file encryption from folder-level inheritance. Key backup, authorized/unauthorized access testing and actual recovery are not retained.

A system restore point was recorded on May 28, titled Before Lab Changes. This demonstrates a recovery preparation step, not a completed rollback. Restore points are not substitutes for independent backups.

## Phase 5 — Remote management and update inventory

The workstation returns a Microsoft WS-Management identity response, stack version 3.0. This shows a protocol response; it does not establish authenticated PowerShell remoting or the ability to execute a remote command.

The installed-product export lists KB5001716 and Microsoft Update Health Tools. These two records are not a complete Windows update or installed-application inventory. A full patch assessment requires additional evidence.

## Phase 6 — IT support troubleshooting and acceptance

The following scenarios are grounded in the observed configuration. The investigative steps are a proposed runbook developed from the reports, not a claim that these were resolved support tickets.

| Support scenario | Evidence-led diagnostic focus | Acceptance test |
| --- | --- | --- |
| Domain login / policy not applied | DNS, DC discovery, time, OU, user vs computer RSoP | Correct sign-in and policy behavior |
| Shared folder access denied or too broad | Share and NTFS ACL, inheritance, user identity | Intended access succeeds; unintended access fails |
| DC firewall disabled | Service dependency mapping, policy ownership, controlled change | Required profiles enabled; services work as intended |
| Remote management failure | Listener, network profile, firewall, authentication | Authorized remote session verified |
| Encrypted-file access or recovery | EFS attributes, certificate/key availability, restore point | Authorized access and recovery validated |
| PXE boot or deployment failure | DHCP, network placement, WDS, boot mode, image compatibility | Disposable client completes deployment |
| Update or clock-related issue | Update history, time source, event logs | Required patches and time alignment verified |

[Full troubleshooting runbook](docs/troubleshooting-runbook.md) — detailed diagnosis, acceptance criteria and evidence limits for seven support scenarios.

## Practical IT support utility — DNS and TCP troubleshooting

[Service connectivity diagnostic script](scripts/Test-ServiceConnectivity.ps1) · [Usage and troubleshooting guide](docs/dns-tcp-troubleshooting.md)

An AI-assisted, read-only PowerShell helper that separates DNS resolution from TCP connection checks for one authorized service. Added after the academic lab; Windows runtime validation is pending. It does not alter the original lab evidence.

## Read-only IT support toolkit

[Browse the toolkit and usage guide](docs/it-support-toolkit.md) — three PowerShell helpers for DNS/TCP connectivity, disk capacity, and Windows service status. These AI-assisted utilities were prepared after the lab; Windows runtime validation is pending.

## Daily IT troubleshooting tips

[Week 1 — five practical troubleshooting lessons and checklist](docs/daily-it-troubleshooting-tips.md)

## Evidence and reproducibility

- [Original evidence inventory](docs/evidence-inventory.md) — all 18 source reports reviewed.
- [Selected report observations](evidence/selected-observations.csv) — privacy-safe structured data.
- [Read-only PowerShell endpoint review](scripts/inspect-endpoint.ps1) — newly assembled diagnostic reference; not an original script or tested live during portfolio preparation.
- [Logical architecture diagram](assets/architecture.svg).

## Skills demonstrated

Windows endpoint and domain administration, user/computer policy interpretation, network configuration, access-control analysis, firewall review, encryption and recovery awareness, deployment inventory, remote-management verification, evidence-based troubleshooting and documentation.

## Scope and limitations

The two original archives are academic report exports, not production incident records. Raw account identifiers, policy dumps and firewall rules are deliberately excluded. No live environment was available to perform new remediation or validation. The disabled DC firewall, broad inherited access, incomplete deployment evidence and unverified restore operation are explicitly documented rather than reported as resolved.

## Languages, tools and evidence status

**Languages and file formats:** PowerShell, CSV, SVG, Markdown.

18 original DC/workstation report exports are inventoried with selected observations, a reconstructed topology and three original cropped screenshots covering the GPO setting, OU link and interactive restriction. Three additional source screenshots are described in the GPO validation case study. The read-only PowerShell helper was assembled after the lab, not live tested. Actual support tickets, firewall remediation and restore completion are not evidenced.
