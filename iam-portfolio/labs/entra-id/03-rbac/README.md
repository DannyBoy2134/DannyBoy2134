# Microsoft Entra ID — Role-Based Access Control (RBAC)

**Status: RBAC is a practical area reported by the author; actual role, assignee and scope details must be added from the lab before a specific assignment is claimed.**

## Objective
Demonstrate that administrative permissions should be assigned according to job responsibility, with the smallest privilege and scope required.

## Keep permission models separate

| Model | Controls | Example scope |
|---|---|---|
| Entra directory roles | Administration of directory identities and settings | Tenant-wide or supported administrative-unit scope |
| Azure RBAC | Access to Azure resource operations | Management group, subscription, resource group or resource |
| Application roles/API permissions | Actions in a particular application or API | Application-defined role or permission |

An Entra directory role does not automatically grant Azure subscription access. Azure RBAC does not automatically grant Entra directory administration.

## Role assignment workflow
1. Identify the administrative task and objects that need management.
2. Select the least-privileged built-in role that can perform the task.
3. Choose the correct assignee (user or eligible role-assignable group where supported).
4. Select the narrowest supported scope.
5. Check active/eligible state and expiry.
6. Verify the assignment and test the intended operation safely.
7. Review audit evidence and record the approval/change reference.

## Least-privilege examples
- A helpdesk member who only handles password resets should not automatically receive Global Administrator.
- A group administrator should not receive unrelated user or application permissions.
- A regional administrator may need an administrative-unit scope rather than tenant-wide access.
- Azure resource administration should use Azure RBAC at the relevant resource scope.

These are design examples, not claims that these assignments were made in the author's tenant.

## Evidence to add
`evidence/entra-id/08-rbac-role-assignments.png` should show role name, principal, scope and assignment state. Mask object IDs and tenant-specific identifiers.

## Completion notes
Record the actual role(s), principal type, scope, active/eligible state, test performed and access deliberately not granted.
