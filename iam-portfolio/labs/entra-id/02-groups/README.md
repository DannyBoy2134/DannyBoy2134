# Microsoft Entra ID — Groups and membership management

**Status: Group administration is a practical learning area reported by the author; exact group names and screenshot evidence are still to be added.**

## Objective
Use groups to simplify access administration by assigning access to a defined set of users rather than maintaining permissions individually.

## Concepts

| Concept | Purpose | Operational check |
|---|---|---|
| Security group | Access control for resources and applications | Confirm security-enabled state and what access the group grants |
| Microsoft 365 group | Collaboration membership for supported services | Do not assume it is interchangeable with every security group |
| Assigned membership | Administrator explicitly adds/removes members | Review membership and audit history |
| Dynamic membership | Membership is evaluated using configured attributes and rules | Inspect the rule and verify resulting membership |
| Owner | Person responsible for group management | Check ownership is appropriate |
| Role-assignable group | Group that can be assigned an Entra directory role under additional restrictions | Treat as privileged and follow the special requirements |

## Workflow
1. Identify the business purpose and resource being protected.
2. Choose the appropriate group and membership type.
3. Use a consistent name and meaningful description.
4. Assign an appropriate owner.
5. Add only approved members.
6. Verify membership against the request.
7. Check what resource/application is actually controlled by the group.
8. Record changes and review whether the group remains necessary.

## Naming example
`GRP-<Department>-<Resource>-<Access>`

Examples such as `GRP-Finance-ERP-Users` are illustrative only; replace them with the names used in the actual lab.

## Evidence to add
- `evidence/entra-id/06-groups-overview.png`: group details, type and membership type.
- `evidence/entra-id/07-groups-membership-owners.png`: member and owner views.

## Verification
Confirm group purpose, type, membership model, ownership and approved membership. Do not confuse group membership with a direct directory role assignment or proof of application authorisation.
