# Lab architecture

## Environments
- Microsoft Entra ID tenant with an Entra ID Premium P1 licence available to the author.
- Windows Server 2022 virtual machine hosted in VMware for on-premises directory learning.
- Python 3.14 environment used for the local IAM decision exercise and Microsoft Graph dependency setup.

## Boundaries

The Entra tenant and the Windows Server VM are documented as separate lab environments. No Entra Connect, hybrid join or directory synchronisation is claimed in this portfolio.

The Python access-decision project is a local learning simulation. It does not authenticate to Microsoft Graph and does not create, update, disable or delete directory objects.

## Conceptual flow

```mermaid
flowchart TD
  HR[Approved personnel request] --> JML[Joiner / Mover / Leaver]
  JML --> E[Entra ID]
  JML --> A[On-premises Active Directory]
  E --> EG[Entra groups and directory roles]
  A --> AO[OUs, users and AD security groups]
  EG --> V[Read-only verification]
  AO --> V
  P[Python sample decision engine] -. learning simulation .-> JML
```

This diagram is a conceptual illustration, not a screenshot or proof of a live integration.
