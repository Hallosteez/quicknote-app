# QuickNote

> A local-first clipboard, notes, documents and workspace app for Windows and Android.

**Current version:** `0.1.0` · **Status:** early functional starter / preview build

QuickNote brings reusable text, prompts, notes, documents and project workspaces into one compact interface. This repository contains the shared web application, a portable Windows launcher and the Android (Capacitor) build setup.

> **Important:** This is an early starter build, not a finished cloud product. Google Drive sync, live public links, collaboration and full background clipboard capture are not implemented yet. Read [CURRENT LIMITATIONS](#current-limitations) and [PRIVACY](PRIVACY.md) before storing important data.

## What is included

- **Clipboard:** saved snippets, prompts, pinning, favourites, copying and item actions.
- **Notes:** lightweight note-taking, rich text and reminders.
- **Documents:** headings, lists, checklists, tables, links, images, quotes and dividers.
- **Workspaces:** group related clipboards, notes, documents and resources by project.
- **Navigation:** global search, recent items, related items and backlinks.
- **Portability:** local-first storage, JSON backup/import and HTML export.
- **Windows:** a small x64 launcher that opens the app in an Edge/Chrome app window.
- **Android:** Capacitor wrapper and a GitHub Actions APK build workflow.

## Download / build

### Windows portable package

The repository does not commit the generated EXE. Build it from source using **Actions → Build Windows Portable → Run workflow**. Download the `QuickNote-Windows-x64-Portable` artifact from the completed run. Extract the ZIP and run `QuickNote.exe`.

The portable launcher requires Microsoft Edge or Google Chrome installed on Windows. It starts a small HTTP server bound to `127.0.0.1` and stores its browser profile in `QuickNote_Data` next to the launcher. Keep the extracted folder together when moving or backing up the app.

### Android debug APK

1. Open the repository's **Actions** tab.
2. Select **Build QuickNote Android APK**.
3. Choose **Run workflow**.
4. Download `QuickNote-Android-debug-APK` from the successful run.
5. Extract the artifact and install the APK on your Android device. Android may ask you to allow installation from that source.

A debug APK is for testing. It is **not** a production Play Store release. Production distribution requires a stable application ID, release signing key, privacy review and release testing. Never commit a keystore or passwords to Git.

### Local Android build

Requirements: Node.js 22 LTS, Java 21, Android Studio / Android SDK, Android Platform 35 and Android Build Tools. From `mobile/`:

```bash
npm install
npm run prepare:www
npx cap add android
npx cap sync android
cd android
# Windows: .\\gradlew.bat assembleDebug
# macOS/Linux: ./gradlew assembleDebug
```

The first build downloads packages and Gradle dependencies. The `android/`, `node_modules/` and `www/` generated folders are intentionally excluded from Git; `npm run prepare:www` copies the canonical `app/` files into `mobile/www/` before packaging.

## Repository structure

```text
.
├── app/                         # Shared HTML, CSS, JS and PWA files
├── launcher/                    # Go source for the Windows portable launcher
├── mobile/                      # Capacitor configuration and Android scripts
├── .github/workflows/           # Windows, Android and source validation workflows
├── docs/                        # Release and repository guidance
├── README.md
├── LICENSE                      # Placeholder: choose/finalise before public release
├── PRIVACY.md
└── SECURITY.md
```

## Current limitations

- **Google Drive sync:** not connected. Use JSON export/import for manual backups and transfer.
- **Live public sharing:** not connected. The app can export a self-contained HTML page; it does not host a public URL or provide server-enforced link permissions.
- **Calendar integration:** not active.
- **Background reminders:** reminders are checked while the app is open; reliable background delivery is not implemented.
- **System-wide clipboard monitoring:** not implemented. The current clipboard library is for items saved within QuickNote; it is not yet an always-on Windows clipboard-history service.
- **Android background tasks:** not implemented.
- **Windows engine:** QuickNote uses the installed Edge/Chrome browser engine rather than bundling its own browser runtime.
- **Security model:** no end-to-end encryption or multi-user cloud backend is included in this starter.

## Data and privacy

QuickNote currently operates locally and does not connect to a QuickNote cloud service. Windows browser-profile data is kept in `QuickNote_Data` beside `QuickNote.exe`. Android app data is stored within the app's WebView storage. Export a JSON backup before uninstalling, clearing app data or moving devices. Do not use this early build to store passwords, recovery codes, financial credentials or other highly sensitive information. See [PRIVACY.md](PRIVACY.md).

## Versioning

Releases use Semantic Versioning where practical: `MAJOR.MINOR.PATCH`. The first starter release is `v0.1.0`. Release notes and known limitations belong in [CHANGELOG.md](CHANGELOG.md).

## Contributing and security

- Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.
- Read [SECURITY.md](SECURITY.md) before reporting a security issue.
- Never commit API keys, OAuth client secrets, signing keys, keystores, passwords, personal backups or `QuickNote_Data/`.

## License

The root `LICENSE` file is a **decision placeholder**, not a final open-source license. Keep the repository private until the copyright holder and intended license are confirmed. See [LICENSE_OPTIONS.md](docs/LICENSE_OPTIONS.md). GitHub's documentation explains that without a license, default copyright rules apply and other users do not receive general permission to reuse the code: https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository
