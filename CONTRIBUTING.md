# Contributing

## Commit cadence

- Commit after each finished milestone.
- During active implementation, do not leave more than 30 minutes of finished work uncommitted.
- Keep each commit focused and use a clear action-based message.
- Run relevant tests before committing.
- Do not push broken work to `main`.

## Sensitive data

Run this before every push:

```bash
npm run security:check
```

Never commit:

- `.env` files or API credentials
- Android signing keys or `local.properties`
- access tokens, passwords, or private keys
- real SMS messages, bank details, VPAs, account numbers, or transaction exports
- private dataset downloads

Use synthetic or clearly anonymized sample data only. If a secret is committed, revoke it first, then remove it from the full Git history before pushing again.
