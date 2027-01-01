# Evidence and redaction

Only native screenshots from the actual lab should be published as evidence.

Before publication, inspect screenshots for:
- Tenant names, tenant IDs and directory domains.
- User principal names, email addresses and real names.
- Object IDs, IP addresses, device names and location details.
- Request IDs and correlation IDs.
- Passwords, MFA codes, QR codes, certificates, tokens, secrets or recovery codes.

Use fictional test identities. Preserve the parts that prove the result, such as account enabled/disabled state, group display names, role name, scope, or OU path.

Keep raw captures and local exports outside the public repository. Read-only PowerShell or Graph output may still contain sensitive directory information and must be reviewed before sharing.

Do not describe a diagram, generated mock-up, code sample or Microsoft Learn completion as proof of a live administrative operation.
