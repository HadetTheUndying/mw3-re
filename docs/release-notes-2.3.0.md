# Launcher 2.3.0 (2026-11-29)

Comes out with MechWarrior 3 1.8.3, Pirate's Moon 1.4.3, MechWarrior 1 Remake 1.2.1, MechWarrior 1 Rebuild 1.2.0,
The Crescent Hawk's Inception 1.2.0 and The Crescent Hawks' Revenge 1.1.0. It offers each one as an update.

## New

- **One BattleTech folder.** Every game the launcher installs goes in the BattleTech folder, in a folder of its own
  named after it, which holds the game's program and your game files together. INSTALL TO can still put a game
  anywhere you choose.
- **Games installed before move into their folder** at their next update. Your game files, music, movies and anything
  the game kept beside its program are copied across and checked first. Only then is the old copy removed, so nothing
  is left behind and nothing of yours is lost. If the new folder already holds something else, the update stays where
  the game was and the log says why.
- **A game you installed yourself updates where it is.** A game set up with its own Setup, or one you unpacked, now
  updates itself when you press its UPDATE in the launcher. The launcher no longer puts a second copy in its own
  folder. (For games released from now on.)
- **A game in the BattleTech folder is found and linked,** wherever the BattleTech folder was put, when it was
  installed by its own Setup or from its dmg.
- **Missing game files are fetched without a press.** When an installed game says its original files are missing,
  its card gets them for you. The launcher looks for your own copy first (an installed game, a disc in a drive, an
  image the game knows) and downloads only when it finds none. CANCEL on the card stops it.
- **A card that can't play says what it lacks.** MechWarrior 3's and Pirate's Moon's cards say GET GAME FILES when
  their files are missing. When a fetch fails, the card's line says GET GAME FILES tries again.
- **A game that stops at its start says why.** The status line shows the game's last words and its own setup screen
  opens. Before, it said only "closed with an error" and pointed at its log.
- **Windows: the Setup installs just for you by default,** into the BattleTech folder in your user's Programs
  folder, with its own entry in Apps. A launcher installed for all users before is removed with one administrator
  prompt. Decline it and the old copy stays, and the Setup says so. Uninstalling the launcher leaves your games'
  folders.
- **New download names:** `BattleTech-Launcher-...`. Older launchers still find this update under the old
  `MW3-Rebuild-...` names.

## Fixed

- **Games started from the launcher leave updates to it.** They no longer run their own update check or show their
  own update prompt.
- **A game started from the launcher that crashes says so again.** Since 1.3.0 neither program showed the crash box;
  the reason was only in the log.
- **Linux: a game started from the launcher's AppImage** no longer takes itself for the launcher's AppImage.
- **Windows: a game's long answer is read whole.** On some computers it was cut short, so the launcher misread the
  game (mech1-remake-re issue #2).
- **A game whose answer can't be read is never started as if it were ready.** Its setup opens instead.
- **A game removed while the launcher is open** (from Apps, or its folder deleted) is noticed at PLAY and on its page.
- **A game uninstalled from its page** no longer offers GAME FILES CHANGE.
- **INSTALL TO for Revenge Rebuild** names its folder right. It read past the end of a table of six game names.
- **UNINSTALL removes only the program.** Your game files, music rips and movies stay in the game's folder.
- **Messages never sit under a button.** Each has its own room, and its words say what happened and what to do; the
  technical details go to the log.
- **A file you pick without its `SHA256SUMS`** gets a message saying where to find it: the same release page.
- **Old downloads are cleared.** The launcher's own downloaded updates no longer stay in the temporary folder, and
  an empty download folder is no longer left behind.
- **The zip copy on Windows updates from the zip,** in its own folder.

## Upgrading

Press UPDATE AVAILABLE in your launcher, or install over it. Your games, saves and settings stay as they are.
