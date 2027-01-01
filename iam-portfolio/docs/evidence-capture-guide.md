# Screenshot evidence capture guide

## General capture rules
- Capture the actual Microsoft Entra admin centre or Windows Server VM.
- Use fictional test accounts and groups only.
- Capture at readable zoom, including enough context to identify the page.
- Mask tenant name/domain, tenant ID, object IDs, UPNs, personal email addresses, IP addresses, device names and request/correlation IDs.
- Never show passwords, MFA codes, QR codes, access tokens, certificates or private keys.
- Keep original captures private; publish only the redacted copy.
- Do not edit the screenshot to add synthetic interface elements, status labels or outcomes.

## Entra ID — JML
1. Joiner: capture user overview, group memberships and audit events if available.
2. Mover: capture old access before the change and final access after the change. Include an intermediate no-membership state only if it was genuinely observed.
3. Leaver: capture disabled account state, relevant access removal and audit events. Capture a fresh sign-in result only if you actually performed that test.

## Entra ID — groups
1. Capture the groups list.
2. Open a representative group and capture its type, membership type and description.
3. Capture members and owners.
4. If dynamic membership was used, capture the actual rule and resulting membership separately. Do not describe assigned membership as dynamic.

## Entra ID — RBAC
1. Capture the role definition and assignment.
2. Show principal type, assignee, scope and active/eligible state.
3. Explain why the chosen role and scope were necessary.
4. Avoid exposing privileged assignments that are not needed to demonstrate the lab.

## Windows Server Active Directory
1. Server Manager: show the VM and AD DS role status.
2. AD Users and Computers: show the actual OU tree.
3. User: show fictional account properties and OU placement.
4. Group: show security group scope/type and purpose.
5. Membership: show the test user in the relevant group.
6. PowerShell: capture read-only Get-ADUser, Get-ADGroup or Get-ADGroupMember output.

Native portal/console screenshots support implementation claims. Diagrams explain concepts. Scripts show how a check could be performed. Keep those evidence types clearly distinguished.
