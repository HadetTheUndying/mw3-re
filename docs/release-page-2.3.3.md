## Download

- **Windows:** [BattleTech-Launcher-Setup-v2.3.3.exe](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.3/BattleTech-Launcher-Setup-v2.3.3.exe)
- **Mac:** [BattleTech-Launcher-v2.3.3-mac.dmg](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.3/BattleTech-Launcher-v2.3.3-mac.dmg)
- **Linux:** [BattleTech-Launcher-v2.3.3-x86_64.AppImage](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.3/BattleTech-Launcher-v2.3.3-x86_64.AppImage)

This is the launcher (named BattleTech). It installs MechWarrior 3, Pirate's Moon, MechWarrior 1 Remake, MechWarrior 1
Rebuild, The Crescent Hawk's Inception and The Crescent Hawks' Revenge for you and keeps them up to date.

## Before you install

- **Upgrading:** press UPDATE AVAILABLE in your launcher, or install over it. Your pilots, saves, settings, mods and
  games are kept.
- **Windows:** the Setup installs just for you by default, in a BattleTech folder.
- **Mac:** signed and notarized by Apple, so it opens like any other app.
- **Linux:** make the AppImage executable, then run it.

## What's new

- **LINK on a game's page starts where your copy most likely is,** its program already selected when found.
- **Windows: taskbar pins to a launcher that moved now start this one.** Pins to an unplugged drive are left alone.
- **Windows: a Setup for all users run with another account's administrator password works for the account that
  started it.**
- **Mac: the launcher no longer writes a test file into Applications/BattleTech** at every start.
- **Older Windows 10: a folder or file name outside your system's language no longer stops the launcher.**
- **The launcher counts installs as well as updates** (the game, the versions, nothing about you);
  `"send_update_counts": false` in `launcher-settings.json` turns it off.

`SHA256SUMS.sig` is the signature of `SHA256SUMS` (Ed25519, public key
`4e2d26a76ab9f92876ca86aa915b9d61de1ed93b854610be07c70179136bfced`).

**Reporting a bug:** attach `mw3launcher.log` from the MechWarrior 3 data folder: `%APPDATA%\BattleTech\MechWarrior 3\`
on Windows, `~/Library/Application Support/BattleTech/MechWarrior 3/` on Mac, `~/.local/share/BattleTech/MechWarrior 3/`
on Linux. A game's own log is `mw3.log` in its folder.

Each game has its own page: [MechWarrior 3](https://github.com/telltaleatheist/mech3-re/releases),
[Pirate's Moon](https://github.com/telltaleatheist/mech3-pm-re/releases),
[MechWarrior 1 Remake](https://github.com/telltaleatheist/mech1-remake-re/releases),
[MechWarrior 1 Rebuild](https://github.com/telltaleatheist/mech1-re/releases),
[Inception](https://github.com/telltaleatheist/inception-re/releases),
[Revenge](https://github.com/telltaleatheist/revenge-re/releases).

Full notes: [release-notes-2.3.3.md](https://github.com/telltaleatheist/mw3-re/blob/v2.3.3/docs/release-notes-2.3.3.md).
A zip instead of the Windows installer, and `SHA256SUMS`, are under Assets below. Older launchers find this update
under the old `MW3-Rebuild-...` names, which are there too.
