# Launcher 2.3.3 (2026-11-30)

A small update to 2.3.2: LINK starts in the right place, taskbar pins follow the launcher, and Setups run by another
account's administrator do the right thing for you.

## New

- **The launcher counts installs as well as updates.** When you install a game, update one, or install or update
  the launcher itself (from UPDATE AVAILABLE or by installing a newer version yourself), it sends one message to
  reverse-engineered.com with only the game's name, the old and new version numbers, what did it and where the
  download came from. Nothing about you or your computer is sent. To turn it off, set `"send_update_counts": false`
  in `launcher-settings.json` in your MechWarrior 3 data folder (docs/launcher-config.md).
- **LINK on a game's page starts where your copy most likely is.** The picker opens on the game's folder with its
  program already selected when it can find one: on Windows where its Setup installed it, then the BattleTech
  folders for you and for all users, then Program Files; on the Mac the game's app wherever it is (not one in the
  Trash or on a disk image), then the BattleTech folder and Applications; on Linux the BattleTech folder, then your
  home folder.

## Fixes

- **Windows: taskbar pins to a launcher that moved now start this one.** A launcher reinstalled from your own
  Programs folder to Program Files, or the other way round, left a pinned launcher going to the copy that was gone.
  At each start the launcher now points such pins, and their icons, at itself. A pin to a copy that still exists, to
  a game, or to a drive that is only unplugged or not connected right now (a USB stick, a network drive) is left
  alone.
- **Windows: a Setup for all users run with another account's administrator password** (when Windows asks for one)
  now works for the account that started it: it takes over that account's own copy of the launcher, if it had one,
  keeps that account's BattleTech settings in its own folder, and leaves its taskbar pins for the launcher to set up
  at its first start. Run as yourself, nothing changes.
- **Mac: the launcher no longer writes a test file into Applications/BattleTech** at every start while looking for
  your games. It reads the folder as it is.
- **Older Windows 10 (before version 1903): a folder or file name outside your system's language no longer stops
  the launcher with an error.** Such a name is passed over and logged instead.

Released with MechWarrior 3 1.8.5, Pirate's Moon 1.4.5 and MechWarrior 1 Remake 1.2.3, each its own update.
