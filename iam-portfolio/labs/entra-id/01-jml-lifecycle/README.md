# Microsoft Entra ID — Joiner, Mover and Leaver (JML)

**Status: Practical area reported by the author; native screenshot evidence and exact tenant-specific details remain to be added.**

## Objective
Demonstrate how identity access should change when an employee joins, changes role/department or leaves. Access should reflect an approved business need and be removed when no longer required.

## Environment
- Platform: Microsoft Entra ID.
- Licence available in the author's lab: Entra ID Premium P1.
- Accounts: fictional lab identities only.
- Evidence sources: user properties, group memberships, audit logs and sign-in logs where available.

## Joiner
1. Confirm an approved request with name/UPN, department, job title, manager and start date.
2. Check for an existing identity to avoid duplicates.
3. Create or enable the account and populate required attributes.
4. Assign only the approved security groups or role-based access groups.
5. Verify account state and final group membership.
6. Review audit events for account creation and membership changes.
7. Record what remains unverified, such as first sign-in, MFA registration or application authorisation.

**Native screenshot pending:** `01-jml-joiner-account.png` and `02-jml-joiner-groups.png` in `evidence/entra-id/`.

## Mover
1. Confirm the approved effective date and new job function.
2. Review current direct and group-based access.
3. Identify access no longer required.
4. Remove old memberships/assignments in line with the approved change.
5. Add the new approved memberships/assignments.
6. Verify the final state and check for excess or conflicting access.
7. Review audit events to corroborate removals and additions.

**Control:** do not assume a department attribute update automatically changes assigned group memberships.

**Native screenshot pending:** `03-jml-mover-before-after.png` in `evidence/entra-id/`.

## Leaver
1. Confirm the leaver instruction and effective date.
2. Disable the account to block new authentication.
3. Revoke sessions where appropriate and supported.
4. Remove group-based access and review direct role/application access.
5. Verify disabled account state and relevant memberships.
6. Review audit events and perform a fresh sign-in negative test only if safe and actually run.
7. Record downstream application and token-lifetime limitations.

**Native screenshot pending:** `04-jml-leaver-disabled.png` and `05-jml-audit-log.png` in `evidence/entra-id/`.

## Verification boundaries

| Lifecycle event | Verify | Does not automatically prove |
|---|---|---|
| Joiner | Account, attributes, approved groups, audit entries | First sign-in, MFA or application access |
| Mover | Old entitlements removed and new entitlements present | The application enforces the intended access |
| Leaver | Account disabled, memberships removed, sessions revoked where available | Immediate expiry of every issued token or downstream account deletion |

## Completion notes

Before describing a specific workflow as implemented, record the fictional test account alias, exact group names, actions personally performed, verification method and evidence filenames. Do not fill in example values as if they were actual tenant data.
