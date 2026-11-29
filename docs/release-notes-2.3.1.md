# Launcher 2.3.1 (2026-11-29)

A small update to 2.3.0. No game changes with it.

## New

- **Updating the launcher no longer walks you through its Setup.** When you press UPDATE AVAILABLE, the new version
  installs where your launcher already is, for just you or for all users as before, with no pages to click through,
  and the launcher opens again by itself. This works for the update from 2.3.0 too.
- **Games can now hear about their updates from the launcher.** From each game's next update on, a game started from
  the launcher shows UPDATE AVAILABLE in its corner when a newer version is out, and sends you back to the launcher
  to get it. A game that is up to date shows nothing.

## Fixes

- **Mac: the app itself carries Apple's notarization ticket.** Before, only the disk image did, so the app you
  dragged into Applications checked with Apple online the first time it opened. It now opens without asking,
  online or not.
- **Windows: the launcher's log says when Windows is not using UTF-8 for it** (Windows 10 before version 1903). Folder
  and file names in a language other than your system's, such as your own name, don't work there, and the log line
  says so plainly.
