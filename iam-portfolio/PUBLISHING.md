# Publishing and maintaining this portfolio

This portfolio is maintained in the `iam-portfolio/` folder of the GitHub profile repository `DannyBoy2134/DannyBoy2134`. The profile README links to this folder.

## Add native evidence

1. Capture the relevant page in your own isolated Entra ID P1 tenant or Windows Server 2022 VM.
2. Use fictional lab accounts only.
3. Redact tenant IDs, domains, UPNs, object IDs, IP addresses, device names, request/correlation IDs and secrets.
4. Save the redacted PNG using the exact filename in `docs/evidence-index.md`.
5. Update the relevant lab README with the date, action performed and what the image proves.
6. Update `docs/implementation-status.md` only when the task and verification have genuinely been completed.

## Move to a standalone repository later

If a dedicated repository is preferred, create an empty repository named `iam-portfolio` in the GitHub account, then copy the contents of this folder into the new repository root. Update the profile README link to point to the new repository.

## Local validation

From this folder, run:

```powershell
python -m unittest discover -s tests -v
python -m labs.python_iam_access_decision.src.jml_access_decision --input sample-data/employees.csv --output output/access-decisions.csv
```

The PowerShell scripts are read-only samples and must be reviewed and tested against a disposable lab before use.
