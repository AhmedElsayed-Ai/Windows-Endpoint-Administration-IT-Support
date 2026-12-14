# Endpoint troubleshooting — evidence and proposed validation

These support scenarios were assembled from the original academic evidence. They are not historical service tickets or claims that the proposed steps were executed.

## 1. Domain sign-in or Group Policy issue
Evidence: workstation RSoP shows domain membership, computer policy applied, user Marketing Lockdown applied and NoControlPanel enabled. The endpoint DNS points to the DC's external adapter. Both hosts have matching time zones; clock synchronization itself is not proven.
Diagnostic sequence: confirm identity and symptom; inspect IP/DNS settings and domain SRV resolution, time sync and DC discovery; use gpresult /r separately for user and computer; inspect Group Policy operational events. Check OU linkage and filtering. Validate the intended restriction under a test user.
Acceptance: correct DNS and domain discovery, intended user and computer policies visible, actual sign-in/restriction verified.

## 2. Shared folder access denied or excessive access
Evidence: share-level Full access for named lab user; NTFS inheritance grants Users Read/Execute and Authenticated Users Modify. Effective access through SMB depends on both layers and group membership. The captured lab user also has local Administrators membership in RSoP.
Diagnostic sequence: identify path, connection identity and requested operation; inspect share permissions, NTFS ACL, inheritance and effective access; test authorized read/write and denied operations under distinct lab accounts. Do not grant Everyone Full Control to bypass diagnosis.
Acceptance: intended operations succeed and unauthorized operations fail; document identity and access path.

## 3. Domain controller firewall exposure — observed issue
Evidence: all three DC firewall profiles disabled. Workstation rule inventory is separate: 625 records, 370 enabled; Domain/Private WinRM HTTP inbound rule enabled, Public equivalent disabled.
Diagnostic sequence: review policy ownership and required AD/DNS/DHCP/WDS dependencies; plan least-privilege rules and a maintenance window, retain console access, enable appropriate firewall profiles in a controlled lab, then verify domain, DNS, DHCP and deployment connectivity. Do not disable firewalls as a default fix.
Acceptance: profiles enabled, required services reachable only as intended. The fix was not captured.

## 4. Remote management
Evidence: WS-Man identity response and configured WinRM firewall rules; no authenticated remote session evidence.
Diagnostic sequence: verify listener, service, current network profile, DNS, firewall scope and authentication. Use Test-WSMan on authorized lab host; confirm an approved authenticated session and record errors if applicable.
Acceptance: authorized remote command succeeds; unapproved access restricted. Identity response alone is insufficient.

## 5. EFS and restore point
Evidence: one encrypted file, folder does not encrypt new files automatically; restore point recorded before lab changes.
Diagnostic sequence: confirm file attributes and EFS certificate/key availability; validate authorized access, recovery-key policy and new-file behavior. Verify restore point availability and use a disposable test snapshot for actual rollback validation.
Acceptance: authorized file access and recovery demonstrated; intended new-file encryption policy verified. No restore or key recovery was captured.

## 6. PXE / WDS / DHCP
Evidence: active private DHCP scope, one enabled boot image and one staged enabled install image. Workstation is on external network; no retained evidence that it was installed through WDS.
Diagnostic sequence: verify client network placement, DHCP leases and options, PXE reachability, WDS services, boot mode, image compatibility and drivers. Test on a disposable client.
Acceptance: PXE boot and intended image installation complete; client can authenticate and receive expected policy.

## 7. Updates and time
Evidence: two installed-product records and Eastern time zones. No complete security-update inventory, synchronization logs or time-source validation.
Diagnostic sequence: inspect update history and relevant event logs, check approved update source and pending restart, compare time source and offset to domain requirements.
Acceptance: required updates verified and clock alignment confirmed.

[Evidence inventory](evidence-inventory.md)
