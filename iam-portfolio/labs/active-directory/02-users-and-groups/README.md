# Active Directory — User accounts and security groups

**Status: Windows Server 2022 lab work in progress; add exact accounts and groups created.**

## Objective

Practise core identity administration: create and maintain user objects, create security groups, manage membership and verify access assignment.

## Tasks to document

- Create a fictional test user and place it in the correct OU.
- Set relevant identity attributes (display name, description, department and title where used).
- Create a security group with a clear purpose.
- Select the correct group scope (domain local, global or universal) for the scenario.
- Add the test user to the group.
- Verify membership from both the group and user views.
- Demonstrate a membership change and verify the final state.

Only list a task as complete if it was personally performed in the VM.

## Concepts

- **OU:** a directory container used to organise objects and support delegated administration/Group Policy.
- **Security group:** a principal that can be granted permissions to resources.
- **Group scope:** defines how group membership and permissions can be used across a domain/forest.
- **AGDLP:** Accounts into Global groups, into Domain Local groups, which receive Permissions. It is a design pattern, not a compulsory fit for every small lab.

## Evidence to add

Capture fictional user properties, security group properties and the group's member list. Use the filenames in the evidence index.
