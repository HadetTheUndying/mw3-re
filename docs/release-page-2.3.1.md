## Download

- **Windows:** [BattleTech-Launcher-Setup-v2.3.1.exe](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.1/BattleTech-Launcher-Setup-v2.3.1.exe)
- **Mac:** [BattleTech-Launcher-v2.3.1-mac.dmg](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.1/BattleTech-Launcher-v2.3.1-mac.dmg)
- **Linux:** [BattleTech-Launcher-v2.3.1-x86_64.AppImage](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.1/BattleTech-Launcher-v2.3.1-x86_64.AppImage)

This is the launcher (named BattleTech). It installs MechWarrior 3, Pirate's Moon, MechWarrior 1 Remake, MechWarrior 1
Rebuild, The Crescent Hawk's Inception and The Crescent Hawks' Revenge for you and keeps them up to date.

## Before you install

- **Upgrading:** press UPDATE AVAILABLE in your launcher, or install over it. Your pilots, saves, settings, mods and
  games are kept.
- **Windows:** the Setup installs just for you by default, in a BattleTech folder.
- **Mac:** signed and notarized by Apple, so it opens like any other app.
- **Linux:** make the AppImage executable, then run it.

## What's new

- **Updating the launcher no longer walks you through its Setup.** UPDATE AVAILABLE installs the new version where
  your launcher is, with no pages, and opens it again. This works for the update from 2.3.0 too.
- **Games can now hear about their updates from the launcher.** From each game's next update on, a game started
  from the launcher shows UPDATE AVAILABLE in its corner when a newer version is out.
- **Mac:** the app itself now carries Apple's notarization ticket, so it opens the first time without checking online.
- **Windows:** the log says when Windows is not using UTF-8 for the launcher (Windows 10 before version 1903), where
  folder and file names in a language other than your system's, such as your own name, don't work.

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

Full notes: [release-notes-2.3.1.md](https://github.com/telltaleatheist/mw3-re/blob/v2.3.1/docs/release-notes-2.3.1.md).
A zip instead of the Windows installer, and `SHA256SUMS`, are under Assets below. Older launchers find this update
under the old `MW3-Rebuild-...` names, which are there too.
