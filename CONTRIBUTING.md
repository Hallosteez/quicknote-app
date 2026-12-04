# Contributing

Thank you for helping improve QuickNote. This project is an early starter release, so check the current limitations before proposing features.

## Before making changes

1. Open an issue describing the problem or proposed improvement.
2. Avoid duplicating an existing issue or pull request.
3. For large changes, discuss the approach before investing in implementation.
4. Do not contribute code or assets unless you have the right to license them under the project's eventual license.

## Development layout

- `app/` is the canonical shared HTML/CSS/JavaScript application.
- `mobile/scripts/prepare-www.cjs` copies `app/` into generated `mobile/www/` before Capacitor builds.
- `launcher/` contains the Windows-only Go launcher.
- Generated folders such as `mobile/android/`, `mobile/node_modules/`, `mobile/www/` and `QuickNote_Data/` should not be committed.

## Checks before a pull request

```bash
node --check app/app.js
node --check mobile/scripts/prepare-www.cjs
```

For Windows launcher compilation (from `launcher/`):

```bash
GOOS=windows GOARCH=amd64 go build -trimpath -o QuickNote.exe .
```

For Android, follow the build steps in `README.md` and test on a real device or emulator where possible.

## Pull request expectations

- Keep changes focused and explain the user problem solved.
- Include screenshots for material UI changes.
- State which platforms were tested and which were not.
- Update `README.md`, `PRIVACY.md`, `CHANGELOG.md` and release notes when behaviour, data handling or limitations change.
- Never include personal data, local databases, generated APKs, signing files or secrets.

By submitting a contribution, you confirm you have the right to submit it. The project owner must publish a clear contribution/license policy before accepting external code contributions.
