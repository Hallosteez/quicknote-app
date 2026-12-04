# Security policy

## Supported versions

| Version | Security support |
|---|---|
| `0.1.x` | Best-effort while this preview line is maintained |

This is an early local-first starter and is not yet suitable for highly sensitive information. See [PRIVACY.md](PRIVACY.md).

## Reporting a vulnerability

Please do **not** publish an exploitable vulnerability, secret, personal data or proof-of-concept that exposes users in a public issue.

If GitHub private vulnerability reporting is enabled for this repository, use **Security → Report a vulnerability**. Otherwise, contact the repository owner privately through an established contact method. Add that monitored contact method before opening the repository publicly.

Include the affected version, platform, reproduction steps, impact and any safe supporting evidence. Do not include real user data or credentials.

## Secret-handling rules

- Never commit OAuth secrets, access tokens, signing keystores, keystore passwords, API keys or private certificates.
- Store build secrets in GitHub Actions secrets or a dedicated secret manager.
- Keep `QuickNote_Data/`, personal backups and test user data out of source control.
- Rotate any credential that has ever been committed, even if the commit is later deleted.
