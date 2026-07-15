# Contributing

## Branch workflow

Do not develop directly on `main`. Start each change from an up-to-date `main` branch and open a pull request.

Use one of these branch patterns:

- `agent/feature-<short-name>` for product work
- `agent/fix-<short-name>` for bug fixes
- `agent/chore-<short-name>` for maintenance, documentation, or tooling
- `agent/experiment-<short-name>` for work that may be discarded

Keep one purpose per branch. If work grows into a separate concern, move it to a new branch and pull request.

## Commit cadence

- Commit after each finished milestone.
- During active implementation, do not leave more than 30 minutes of finished work uncommitted.
- Keep each commit focused.
- Run relevant tests before committing.
- Do not push broken work to `main`.

Use this commit format:

```text
type(scope): imperative summary
```

Valid types are `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, and `build`.

Examples:

```text
feat(forecast): detect variable monthly utility bills
fix(parser): reject OTP messages with rupee symbols
docs(android): explain SMS permission limits
```

Add a commit body when the reason, trade-off, privacy impact, or test method is not obvious from the summary.

## Pull requests

- Open a draft pull request after the first reviewable milestone.
- Use the same descriptive format for the PR title.
- Explain what changed, why it changed, user impact, validation, and privacy impact.
- Link related issues or datasets when they exist.
- Add screenshots for visible interface changes.
- Keep the PR updated when its scope changes.
- Mark it ready only after tests and the secret scan pass.
- Merge through the pull request. Do not push directly to `main`.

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
