# Danny's IAM & Identity Operations Portfolio

**Microsoft Entra ID · Active Directory Domain Services · Joiner–Mover–Leaver · Groups · RBAC · PowerShell · Python**

A practical portfolio documenting my development in Identity and Access Management (IAM), using a Microsoft Entra ID tenant and a Windows Server 2022 virtual lab.

> **Evidence status:** The JML, group-management and RBAC areas reflect practical work I have identified in my Entra ID lab. My tenant and Windows Server screenshots have not yet been supplied to this repository. The evidence section therefore contains capture instructions only: no screenshot mock-ups are presented as proof. The Windows Server lab is still being developed, and its exact configuration must be recorded from the VM.

## Portfolio at a glance

| Area | Environment | Current status | Evidence |
|---|---|---|---|
| Joiner–Mover–Leaver | Microsoft Entra ID P1 | Practised; workflow documented | Native screenshots and exact actions to add |
| User and group administration | Microsoft Entra ID | Practised; operating model documented | Group and membership captures to add |
| RBAC | Microsoft Entra ID | Practised; role/scope details to confirm | Role, assignee, scope and state to add |
| Active Directory | Windows Server 2022 / VMware | Home lab in development | Actual server, OU, user and group captures to add |
| IAM access decision exercise | Python | Implemented as a learning project | Code and 8 unit tests included |
| Microsoft Graph | Python / MSAL | Dependencies load locally (MSAL 1.40.0, Requests 2.34.2) | No live Graph provisioning or query is claimed here |

A licence or a completed learning module is not proof that a specific control was configured. This portfolio separates practical work reported by me, reproducible source code and evidence that is still outstanding.

## About me

I am a Cyber Security undergraduate at The Open University, building towards junior IAM, identity operations and access management roles. I hold CompTIA Security+ and am developing practical capability across Entra ID, Windows Server Active Directory, identity lifecycle management and automation.

My previous Army Clerk appointment provides relevant process experience: I created and amended personnel records in JPA and supported recruitment/onboarding, leave and absence, promotions and transfers. That was personnel administration rather than an IAM engineering role, but it strengthened the accuracy, confidentiality and lifecycle discipline that matter in identity operations.

## Featured labs

### 1. Entra ID — Joiner, Mover and Leaver
The JML walkthrough covers request validation, account creation/enablement, identity attributes, group assignment, transfer access changes, leaver disablement, session revocation and verification. The exact operations and final outcomes must be recorded from the tenant.

[Open the JML lab](labs/entra-id/01-jml-lifecycle/README.md)

### 2. Entra ID — Groups
Documents security groups, Microsoft 365 groups, assigned and dynamic membership, ownership, naming, group-based access and membership verification.

[Open the groups lab](labs/entra-id/02-groups/README.md)

### 3. Entra ID — RBAC
Explains Entra directory roles, role assignments, administrative-unit scope, active versus eligible assignment and least privilege. It distinguishes Entra directory roles from Azure resource RBAC and application roles.

[Open the RBAC lab](labs/entra-id/03-rbac/README.md)

### 4. Windows Server 2022 — Active Directory
Documents AD DS, organisational units, user accounts, security groups, group membership and read-only PowerShell verification in a VMware home lab. No Entra Connect or hybrid synchronisation is claimed.

[Open the Active Directory lab](labs/active-directory/README.md)

### 5. Python — IAM access decision exercise
Processes fictional employee records and applies simple rules to identify access eligibility, leaver disablement or manual review. It does not connect to or modify an identity directory.

[Open the Python project](labs/python_iam_access_decision/README.md)

## Architecture

```mermaid
flowchart LR
  HR[Approved personnel request] --> JML[JML process]
  JML --> E[Microsoft Entra ID]
  JML --> A[Windows Server Active Directory]
  E --> G[Security groups]
  E --> R[Directory role assignments]
  A --> O[Organisational units]
  A --> AG[AD security groups]
  G --> V[Read-only verification]
  R --> V
  AG --> V
  P[Python learning exercise] -. simulated decision logic .-> JML
```

This is a conceptual illustration, not proof that Entra ID and on-premises AD are synchronised.

## Repository map
- `docs/implementation-status.md` — what is completed, practised, in progress or awaiting evidence.
- `docs/evidence-index.md` — exact screenshot filenames and what each should prove.
- `docs/evidence-capture-guide.md` — capture sequence and redaction guidance.
- `labs/entra-id/` — JML, groups and RBAC walkthroughs.
- `labs/active-directory/` — Windows Server AD walkthroughs.
- `labs/python_iam_access_decision/` — Python source.
- `scripts/` — read-only Entra ID and AD reporting examples.
- `tests/` — Python unit tests.
- `evidence/` — native screenshot evidence to add.

## Run the Python project

```powershell
python -m unittest discover -s tests -v
python -m labs.python_iam_access_decision.src.jml_access_decision --input sample-data/employees.csv --output output/access-decisions.csv
```

The sample data is fictional. The code reads a CSV and writes a decision report; it does not grant or remove access.

## Safety and accuracy
- Use fictional identities in a disposable lab only.
- Never commit passwords, tokens, client secrets, certificates, private keys or real employee data.
- Redact tenant IDs/domains, UPNs, object IDs, email addresses, IP addresses, device names and request/correlation IDs.
- Use least-privileged roles and read-only scripts for evidence gathering.
- Group membership does not by itself prove downstream application authorisation.
- A disabled account or session revocation does not prove every previously issued token has instantly expired in every application.
- Mark a feature as implemented only after the operation and its result have been verified.

See [implementation status](docs/implementation-status.md), [evidence index](docs/evidence-index.md) and [capture guide](docs/evidence-capture-guide.md).

*Maintained by Danny · [@DannyBoy2134](https://github.com/DannyBoy2134)*
