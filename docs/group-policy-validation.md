# Group Policy implementation & workstation validation

**May 28–29, 2026 | Academic Windows endpoint lab**

## Objective
Apply a targeted user restriction to the Marketing organizational unit (OU), then verify the policy at both the domain-controller and endpoint layers. This is an intentional policy restriction, not a broken Control Panel or an unauthorized bypass.

## Evidence chain

| ID | Original source | Direct observation | Interpretation |
| --- | --- | --- | --- |
| GPO-01 | GPO exists.png | Marketing Lockdown listed and enabled in Group Policy Management | Policy object exists; does not alone prove application |
| GPO-02 | GPO linked.png | Marketing link enabled, Enforced: No; Authenticated Users security filtering | Link and filtering documented |
| GPO-03 | Marketing.png | Marketing OU contains a user, a security group and Wkstn01 computer | Directory objects are present |
| GPO-04 | Control Panel restriction.png | User Configuration / Policies / Administrative Templates / Control Panel: Prohibit access to Control Panel and PC settings = Enabled | Intended restriction configured |
| GPO-05 | AhmedWkstn01(2).zip / file9.txt | Marketing Lockdown in applied user GPOs; NoControlPanel policy | Resultant Set of Policy corroborates applied setting |
| GPO-06 | Control Panel is blocked by GPO.png | Windows Restrictions dialog: operation cancelled due to restrictions | Interactive endpoint outcome consistent with the configured policy |
| GPO-07 | Wkstn01 c screenshoot.png | Workstation report files visible in File Explorer | Evidence collection, not proof of a separate control |

## Interactive validation

![Original Windows Restrictions dialog, cropped and palette optimized](../screenshots/01-control-panel-restriction.png)

The original supplied capture was cropped to the dialog and converted to an optimized PNG without changing its text. The dialog is generic; by itself it does not identify the specific GPO. The separate policy editor, OU link and RSoP evidence support the attribution. Two additional original captures are published below, cropped and palette optimized. The other three full captures were reviewed locally and are described above; they are not public attachments.

### Policy configuration

![Original policy editor — Control Panel restriction enabled](../screenshots/02-policy-setting.png)

### OU linkage

![Original policy linkage — Marketing link enabled](../screenshots/03-policy-ou-link.png)

## Support methodology

When a user reports this restriction, confirm the affected identity and requested task, review applicable policy and OU membership, distinguish a deliberate restriction from a fault, and explain the outcome to the user. If access is required, escalate to the policy owner for an approved exception. Do not disable domain policy merely to restore access. Verify any approved change using a suitable test identity and updated RSoP. These are proposed support procedures, not a separately resolved service ticket.

The two resubmitted archives are byte-identical to the previously reviewed 10 workstation and 8 domain-controller reports. No duplicate raw exports or credentials are published. Other controls, including least privilege and domain-controller firewall remediation, remain subject to the original project limitations.
