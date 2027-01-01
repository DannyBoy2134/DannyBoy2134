# Python — IAM access decision exercise

**Status: Implemented as a learning exercise.**

This project builds on the beginner Python work using employee dictionaries, status/department checks and a reusable `determine_access()` function.

## What it does
- Reads fictional employee records from CSV.
- Checks employee status and department.
- Produces `ELIGIBLE`, `DISABLE` or `MANUAL_REVIEW`.
- Writes a CSV decision report.
- Includes unit tests for approved departments, terminated accounts, pending status, missing fields and batch processing.

It does not create, disable or modify accounts in Entra ID or Active Directory.

## Run

```powershell
python -m unittest discover -s tests -v
python -m labs.python_iam_access_decision.src.jml_access_decision --input sample-data/employees.csv --output output/access-decisions.csv
```

## Decision rules

| Input | Decision |
|---|---|
| Status is Terminated | DISABLE |
| Status is Active and department is IT, HR or Finance | ELIGIBLE |
| Missing fields, unknown status or unapproved department | MANUAL_REVIEW |

`ELIGIBLE` means only that the fictional record meets this small sample rule. It is not approval or an access grant.

## Limitations
The exercise trusts the supplied CSV, does not validate authoritative HR data, does not connect to Graph and does not calculate application entitlements or nested group membership. Production use would need stronger validation, approval controls, audit logging and formal change handling.
