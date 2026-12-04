# Privacy and local data handling

**Applies to:** QuickNote starter version `0.1.0`.

## Current data storage

- **Windows:** the portable launcher creates `QuickNote_Data/BrowserProfile` next to `QuickNote.exe`. The browser engine stores the app's local browser data in that profile.
- **Android:** app data is held inside the Android application's WebView storage.
- **Backups:** the application supports JSON export/import. Keep backups in a location you control.

## Network behaviour in this starter build

The starter app does not connect to a QuickNote-operated cloud service and does not currently implement Google Drive synchronisation, account login, analytics, telemetry, public hosting or a collaboration backend. The Windows launcher serves the local app on loopback (`127.0.0.1`) only.

The Android/Capacitor build downloads build dependencies from their respective package repositories during compilation. This is a build-time process, not QuickNote note synchronisation.

## Sharing and exports

An exported HTML document is a file that the user must choose where to save or upload. It is not a protected public share link. Anyone who obtains an exported file can read its contents. Review exports before sending or publishing them.

## Sensitive information

This early build has no end-to-end encryption, server-side access control or secure secret vault. Do not store passwords, recovery phrases, private keys, payment details or highly sensitive personal information in it.

## Before cloud features are introduced

A future release that adds Google OAuth, Drive sync, hosted shares, analytics or collaboration must update this policy to explain data categories, permissions, retention, deletion, processors, security controls and contact details. Request only the minimum OAuth scopes required and never place client secrets or private keys in client-side code.

## Contact

Before public release, add a monitored privacy contact or support page here. Do not publish a personal email address unless the project owner intends it to be public.
