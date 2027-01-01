# Active Directory — Access verification

## Objective

Use read-only tools to confirm user and group state rather than relying on memory or an earlier screen capture.

## PowerShell examples

Run on a system with the ActiveDirectory module and access to your disposable lab domain. Replace example names with your own fictional lab objects.

```powershell
Import-Module ActiveDirectory

Get-ADUser -Identity 'lab.user01' -Properties Enabled,Department,Title,MemberOf |
    Select-Object SamAccountName,Enabled,Department,Title,DistinguishedName

Get-ADGroup -Identity 'GRP-Finance-Users' -Properties GroupScope,GroupCategory,Description |
    Select-Object Name,GroupScope,GroupCategory,Description,DistinguishedName

Get-ADGroupMember -Identity 'GRP-Finance-Users' |
    Select-Object Name,ObjectClass,SamAccountName

Get-ADPrincipalGroupMembership -Identity 'lab.user01' |
    Select-Object Name,GroupScope,GroupCategory
```

These commands read directory data; they do not make changes.

## Evidence

Capture the PowerShell output only after running the commands against your own lab. Redact domain names, user identifiers and object IDs before publishing.
