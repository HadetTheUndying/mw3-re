# Launcher 2.4.0 (2026-12-01)

A portable launcher on Windows, and UPDATE ALL lets you pick what to update.

## New

- **Windows: a portable zip.** `BattleTech-Launcher-v2.4.0-win64-portable.zip` is the usual zip with a
  `portable.txt` beside `mw3launcher.exe`. A copy made from it keeps its settings, and the games it installs with
  their saves, in its own folder, with nothing in `%APPDATA%` or `%LOCALAPPDATA%` and no taskbar pins, so it can live
  on a USB stick or in any folder you like. Each game's first start copies in your pilots and saves from your usual
  folders, if there are any (copied, never moved). Delete `portable.txt` to use the usual folders again. The usual
  zip and the Setup are not portable, and updating them never makes a copy portable. A portable copy and its games
  update like any other and stay portable.
- **UPDATE ALL lets you choose.** The button at the bottom left now says how many updates there are, for example
  UPDATE ALL (3). It opens a list with a ticked row for each update, from the version you have to the new one, the
  launcher's own last. Untick any you want to leave for later. The rest install one after another under one progress
  bar; one that fails doesn't stop the others, and its row says why. A game you started from the launcher can't be
  ticked while it runs. CANCEL stops the one at work and skips the rest. The UPDATE LAUNCHER / NOT NOW box no longer
  pops up: the launcher's own update is the last row of the list, and it restarts once it is in.

## Fixes

- **Mac: a game could be left without its version for the whole session.** At start the launcher asks every game
  for its version at once, and on the Mac one of those starts could fail ("posix_spawn() failed: Bad file
  descriptor" in the log), so that game's page didn't show what you have until the next start. Programs now start
  one at a time and are tried again when starting fails.
- **Windows: an update or uninstall under a game you started yourself no longer leaves files behind.** Windows
  can't delete a program while it runs, so removing the old copy could stop part way and leave a `.rebuild-gone`
  folder in the game's folder. The launcher now finishes it at its next start, install or uninstall, including ones
  an older launcher left.
- **Updates of zip and portable copies on Windows wait out a file the antivirus holds for a moment,** instead of
  giving up.

Released with MechWarrior 3 1.9.0, Pirate's Moon 1.5.0 and MechWarrior 1 Remake 1.3.0, each its own update.
