# Windows Server 2022 — Active Directory Domain Services

**Environment:** Windows Server 2022 virtual machine hosted in VMware. The author is developing hands-on Active Directory capability; exact domain, OU and group details must be confirmed from the VM.

## Scope
- Active Directory Domain Services and domain concepts.
- Organisational units for organising objects and supporting delegation/GPO linking.
- User accounts and account attributes.
- Security groups, group scope and membership.
- Read-only PowerShell verification using the ActiveDirectory module.

No synchronisation relationship with Microsoft Entra ID is claimed.

## Walkthroughs
- [Directory structure and OUs](01-directory-structure/README.md)
- [User accounts and security groups](02-users-and-groups/README.md)
- [Access verification](03-access-verification/README.md)

## Evidence to add
- `evidence/active-directory/01-server-manager-adds.png`: Server Manager and AD DS role.
- `evidence/active-directory/02-aduc-ou-structure.png`: actual ADUC OU tree.
- `evidence/active-directory/03-ad-user-properties.png`: fictional user properties and OU.
- `evidence/active-directory/04-ad-security-groups.png`: group scope/category/purpose.
- `evidence/active-directory/05-ad-group-membership.png`: actual test user membership.
- `evidence/active-directory/06-ad-powershell-verification.png`: read-only PowerShell result.

## Reflection
OUs organise directory objects and support delegation and Group Policy linking. Security groups are commonly used to grant permissions. Placing a user in an OU is not the same as granting resource access through a group or ACL.
