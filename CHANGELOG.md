# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [45ecf06] - 2026-12-22 21:32:39 IST

- **Progression**: `0bc95d4` --> `820d4c0` --> `b2f1bca` --> `45ecf06`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `45ecf06`
- **Timestamp (IST)**: `2026-12-22 21:32:39 IST`
- **Commit Message**: `style: apply Cashora design system`

### Progression Summary
Introduced a navy, teal and white Material 3 design system with AppColors, AppTypography, AppSpacing, AppIcons and custom light/dark ThemeData.
Added reusable widgets (AppCard, AppButton, AppBrandHeader, AppSectionHeader, AppEmptyState, AppPageTransition, ResponsiveContent/ResponsiveGrid) and refreshed all three screens plus the add-transaction sheet.
Added responsive two-column tablet layouts, smooth fade/slide transitions and 11 UI tests across five Android screen sizes, theme switching and transaction creation.
Verified flutter analyze (0 issues), flutter test (11 passed) and flutter build apk --release (48.7 MB).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-22__20-01-11.log is still empty (0 bytes), so no keystrokes were recorded for this design session.
No keylogger log content is available to compare against the staged UI changes.
The log file remains present but was not written to during this work.

---

## [b2f1bca] - 2026-12-22 20:57:28 IST

- **Progression**: `0bc95d4` --> `85e0a69` --> `b2f1bca`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `b2f1bca`
- **Timestamp (IST)**: `2026-12-22 20:57:28 IST`
- **Commit Message**: `feat: add Cashora finance app`

### Progression Summary
Created the Cashora Flutter app in Source-Code/ with lib/, android/, web/, test/, assets/ and pubspec.yaml.
Added Material 3 light/dark theme, reusable feature/architecture layers, offline-first local storage via shared_preferences, and dashboard, transactions and settings screens.
Added widget and model tests, and configured the Windows Flutter SDK 3.50.3 toolchain for Android APK release builds.
Verified flutter pub get, flutter analyze (0 issues), flutter test (2 passed) and flutter build apk --release (48.5 MB).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-22__20-01-11.log is present but empty (0 bytes), so no keystrokes were recorded for this session.
No keylogger log content is available to compare against the staged Cashora changes.
A newer empty log file indicates the keylogger may be running without capturing input.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
