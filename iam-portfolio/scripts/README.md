# Read-only identity reporting scripts

These scripts inspect identity state and write local reports. They do not provision users, change group memberships, assign roles or disable accounts.

## Microsoft Entra ID

- `entra-id/Get-EntraGroupInventory.ps1` — read-only group inventory using Microsoft Graph.
- The script requires the Microsoft Graph PowerShell SDK and delegated `Group.Read.All` scope; consent only in a disposable lab.

## Active Directory

- `active-directory/Get-ADLabAccessSnapshot.ps1` — read-only account and direct group-membership snapshot using the ActiveDirectory module.

## Safety

Run only against fictional lab identities. Review local output because it may contain personal or tenant-specific values. Do not commit raw CSV/JSON exports. Script execution has not been validated in the author's environment as part of this publication.
