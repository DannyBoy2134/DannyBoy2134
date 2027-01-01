# Danny's IAM & Identity Operations Portfolio

**Microsoft Entra ID · Active Directory Domain Services · Joiner–Mover–Leaver · Groups · RBAC · PowerShell · Python**

A practical portfolio documenting my development in **Identity and Access Management (IAM)**. It brings together my Microsoft Entra ID Premium P1 learning environment, Windows Server 2022 VMware lab, Python IAM exercises and identity-administration documentation.

> **Evidence status:** This repository separates practical areas I have worked on, learning exercises and work still in progress. Native screenshots from my own Entra ID tenant and Windows Server VM have not yet been added. The evidence index explains exactly which screenshots should be captured. No generated mock-ups are presented as proof.

## About Me

I am a **Cyber Security undergraduate at The Open University** and **CompTIA Security+ certified**, focused on building a career in junior IAM, Identity Operations and Access Management.

My current technical development centres on Microsoft Entra ID, identity lifecycle management, groups, RBAC and on-premises Active Directory. I have an **Entra ID Premium P1** licence available for my lab work and am studying towards the **Microsoft SC-300: Identity and Access Administrator** certification.

I have completed Microsoft Learn modules covering initial Entra ID configuration, identity creation and management, external identities, hybrid identity and multifactor authentication. I am building on this study through practical exercises, including user and group administration, JML processes, role-based access concepts and least-privilege thinking.

I am also developing a **Windows Server 2022 virtual lab in VMware** to strengthen my understanding of Active Directory Domain Services, organisational units, users, security groups and directory administration. Alongside this, I have built a beginner Python IAM exercise that evaluates fictional employee records using department and account-status rules. My local Microsoft Graph environment has successfully loaded MSAL 1.40.0 and Requests 2.34.2; I am continuing to develop and verify practical Graph operations.

Before moving into cybersecurity, I served in the British Army and spent one year as an **Army Clerk**. I used the Joint Personnel Administration (JPA) system to create and amend personnel records and supported recruitment and onboarding, leave and absence administration, promotions and transfers. Although this was not a dedicated IAM role, it gave me transferable experience in accurate record keeping, controlled personnel changes, confidentiality and procedure-driven administration.

My current customer-facing work at Sainsbury's has also strengthened my communication, organisation and service-focused approach.

## Current Learning & Achievements

- **CompTIA Security+ — Certified.**
- Completed Microsoft Learn modules for Entra ID initial configuration, identity management, external identities, hybrid identity and MFA.
- Preparing for **SC-300: Identity and Access Administrator**.
- Developing practical skills in an Entra ID Premium P1 lab, with a focus on JML, groups, RBAC and least privilege.
- Built a Python access-decision exercise using fictional employee records, conditional logic and a reusable function.
- Established a local Python environment with Microsoft Graph dependencies (MSAL 1.40.0 and Requests 2.34.2); live Graph provisioning is not claimed.
- Developing a Windows Server 2022 VMware lab for Active Directory administration.

## Portfolio at a Glance

| Area | Environment | Current status | Evidence |
|---|---|---|---|
| Joiner–Mover–Leaver | Microsoft Entra ID P1 | Practised; workflows documented | Native screenshots and exact actions to add |
| User and group administration | Microsoft Entra ID | Practised; operating model documented | Group and membership captures to add |
| RBAC | Microsoft Entra ID | Developing practical understanding | Actual role, assignee, scope and state to document |
| Active Directory | Windows Server 2022 / VMware | Home lab in development | Actual server, OU, user and group captures to add |
| IAM access decision exercise | Python | Implemented as a learning project | Code and 8 unit tests included |
| Microsoft Graph | Python / MSAL | Local dependencies load successfully | No live Graph provisioning or query is claimed here |

A licence or completed learning module is not proof that a particular control was configured. This portfolio distinguishes practical work, learning exercises, reproducible code and evidence that is still outstanding.

## Featured Labs

### 1. Entra ID — Joiner, Mover and Leaver

The JML walkthrough covers request validation, account creation or enablement, identity attributes, group assignment, transfer access changes, leaver disablement, session revocation and verification. The exact operations and final outcomes must be recorded from the tenant.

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

### 5. Python — IAM Access Decision Exercise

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

## Repository Map

- `docs/implementation-status.md` — what is completed, practised, in progress or awaiting evidence.
- `docs/evidence-index.md` — exact screenshot filenames and what each should prove.
- `docs/evidence-capture-guide.md` — capture sequence and redaction guidance.
- `labs/entra-id/` — JML, groups and RBAC walkthroughs.
- `labs/active-directory/` — Windows Server AD walkthroughs.
- `labs/python_iam_access_decision/` — Python source.
- `scripts/` — read-only Entra ID and AD reporting examples.
- `tests/` — Python unit tests.
- `evidence/` — native screenshot evidence to add.

## Run the Python Project

```powershell
python -m unittest discover -s tests -v
python -m labs.python_iam_access_decision.src.jml_access_decision --input sample-data/employees.csv --output output/access-decisions.csv
```

The sample data is fictional. The code reads a CSV and writes a decision report; it does not grant or remove access.

## Safety and Accuracy

- Use fictional identities in a disposable lab only.
- Never commit passwords, tokens, client secrets, certificates, private keys or real employee data.
- Redact tenant IDs/domains, UPNs, object IDs, email addresses, IP addresses, device names and request/correlation IDs.
- Use least-privileged roles and read-only scripts for evidence gathering.
- Group membership does not by itself prove downstream application authorisation.
- A disabled account or session revocation does not prove every previously issued token has instantly expired in every application.
- Mark a feature as implemented only after the operation and its result have been verified.

See [implementation status](docs/implementation-status.md), [evidence index](docs/evidence-index.md) and [capture guide](docs/evidence-capture-guide.md).

*Maintained by Danny · [@DannyBoy2134](https://github.com/DannyBoy2134)*
