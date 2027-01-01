# Active Directory — Domain and OU structure

**Status: Windows Server 2022 lab work in progress; capture your actual server and OU layout.**

## Objective

Understand how a Windows domain organises directory objects and how OUs can support delegated administration and Group Policy application.

## Design example

This is a suggested learning layout only. Replace it with the structure that actually exists in your VM.

```text
<lab-domain>
└── OU=Company
    ├── OU=Users
    │   ├── OU=IT
    │   ├── OU=HR
    │   └── OU=Finance
    ├── OU=Groups
    ├── OU=Workstations
    └── OU=Servers
```

Do not reorganise an existing lab only to match this example.

## What to document

1. Windows Server version and VM platform.
2. Whether AD DS is installed and the server is promoted to a domain controller.
3. The redacted/fictional domain label.
4. Actual OU names and the purpose of each.
5. Any Group Policy Objects linked and what they configure.
6. Any OU delegation configured.

## Evidence to add

- Server Manager showing AD DS role status.
- Active Directory Users and Computers showing the actual OU tree.
