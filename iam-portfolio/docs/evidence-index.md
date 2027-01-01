# Evidence index

No native screenshots are included at this stage. Capture the following views from your own lab, redact them, and save them with the filenames below.

## Microsoft Entra ID

| Filename to add | Capture | What it should demonstrate |
|---|---|---|
| `evidence/entra-id/01-jml-joiner-account.png` | Joiner account overview | Fictional test identity, account state and relevant attributes |
| `evidence/entra-id/02-jml-joiner-groups.png` | Joiner group membership | Only approved groups assigned for the role |
| `evidence/entra-id/03-jml-mover-before-after.png` | Mover before and after | Old access removed and approved new access present |
| `evidence/entra-id/04-jml-leaver-disabled.png` | Leaver account state | Account disabled and relevant access removed |
| `evidence/entra-id/05-jml-audit-log.png` | Audit log | Relevant identity and membership events |
| `evidence/entra-id/06-groups-overview.png` | Group overview | Group name, type, membership type and purpose |
| `evidence/entra-id/07-groups-membership-owners.png` | Members and owners | Membership and ownership of a fictional test group |
| `evidence/entra-id/08-rbac-role-assignments.png` | Role assignment | Role name, assignee, scope and assignment state |

## Windows Server Active Directory

| Filename to add | Capture | What it should demonstrate |
|---|---|---|
| `evidence/active-directory/01-server-manager-adds.png` | Server Manager | Actual Windows Server VM and AD DS role |
| `evidence/active-directory/02-aduc-ou-structure.png` | AD Users and Computers | Actual OU structure |
| `evidence/active-directory/03-ad-user-properties.png` | Fictional user | Account attributes and correct OU placement |
| `evidence/active-directory/04-ad-security-groups.png` | Security groups | Group scope, category and intended purpose |
| `evidence/active-directory/05-ad-group-membership.png` | Group membership | Fictional user membership in the relevant group |
| `evidence/active-directory/06-ad-powershell-verification.png` | PowerShell output | Read-only Get-ADUser/Get-ADGroup/member query |

## Publication rule

Do not create mock screenshots, synthetic success banners or fabricated directory data. A diagram is an illustration; a script is supporting tooling; neither proves that a portal or server action happened.
