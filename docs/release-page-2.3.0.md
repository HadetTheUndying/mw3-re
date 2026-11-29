## Download

- **Windows:** [BattleTech-Launcher-Setup-v2.3.0.exe](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.0/BattleTech-Launcher-Setup-v2.3.0.exe)
- **Mac:** [BattleTech-Launcher-v2.3.0-mac.dmg](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.0/BattleTech-Launcher-v2.3.0-mac.dmg)
- **Linux:** [BattleTech-Launcher-v2.3.0-x86_64.AppImage](https://github.com/telltaleatheist/mw3-re/releases/download/v2.3.0/BattleTech-Launcher-v2.3.0-x86_64.AppImage)

This is the launcher (named BattleTech). It installs MechWarrior 3, Pirate's Moon, MechWarrior 1 Remake, MechWarrior 1
Rebuild, The Crescent Hawk's Inception and The Crescent Hawks' Revenge for you and keeps them up to date.

## Before you install

- **Game files:** none are included. Each game uses your own copy (an install, a disc in a drive, a disc image).
- **Upgrading:** press UPDATE AVAILABLE in your launcher, or install over it. Your pilots, saves, settings, mods and
  games are kept.
- **Windows:** the Setup installs just for you by default, in a BattleTech folder. If your launcher was installed for
  all users, the Setup asks once for administrator rights to remove that copy.
- **Mac:** signed and notarized by Apple, so it opens like any other app.
- **Linux:** make the AppImage executable, then run it.

## What's new

- **One BattleTech folder.** Each game the launcher installs gets a folder of its own there, with its program and
  your game files together. Games installed before move in at their next update; your files are copied and checked
  before the old copy goes.
- **Games you installed yourself update where they are,** and a game installed in the BattleTech folder by its own
  Setup or dmg is found and linked.
- **Missing game files are fetched for you.** The launcher looks for your own copy first and downloads only when it
  finds none. A card that can't play says what it lacks.
- **A game that stops at its start says why,** and its setup screen opens.
- **Fixes:** a game's crash box shows again; games leave updates to the launcher; on Windows a game's long answer is
  read whole (mech1-remake-re issue #2); on Linux a game started from the launcher's AppImage no longer takes itself
  for it; messages never sit under a button.
- MechWarrior 3 1.8.3, Pirate's Moon 1.4.3, MechWarrior 1 Remake 1.2.1, MechWarrior 1 Rebuild 1.2.0, Inception 1.2.0
  and Revenge 1.1.0 come out with this launcher; it offers them as updates.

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

Full notes: [release-notes-2.3.0.md](https://github.com/telltaleatheist/mw3-re/blob/v2.3.0/docs/release-notes-2.3.0.md).
A zip instead of the Windows installer, and `SHA256SUMS`, are under Assets below. Older launchers find this update
under the old `MW3-Rebuild-...` names, which are there too.
