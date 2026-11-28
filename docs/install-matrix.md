# Install matrix: every game, every way in (2026-11-28)

The aim: a player can install any game on its own, link it to the launcher, unlink it, relink it, update it from inside the game or from the launcher, and get its original files either way, on every platform, with no surprises.

Games: MW3, Pirate's Moon, MW1 Remake (mech3-re, mech3-pm-re, mech1-remake-re); Inception, Revenge, MW1 Rebuild (inception-re, revenge-re, mech1-re).
Install kinds: Windows Setup (current user), Windows Setup (all users), Windows zip, Mac dmg app, Linux AppImage, Linux folder (tar.gz).

## A. On its own
1. Each package starts the game itself (its setup on a first run, then play), never the launcher.
2. Each Windows Setup has its own AppId, its own Add/Remove entry and its own default folder. It never installs over the launcher or another game, and the launcher's Setup never installs over a game.
3. A first start without the launcher: the kit's setup finds or fetches the original files, then plays.

## B. With the launcher
4. Link: the launcher finds or adopts a copy installed on its own (or the player points it there), shows it as installed, and PLAY starts that copy.
   Known and accepted (2026-11-28): a Linux folder (tar.gz) copy is found by itself only once its first start has written its record (rebuild-program.txt); before that, LINK A COPY ALREADY INSTALLED finds it.
5. Unlink: the launcher forgets the copy without deleting it, and the game still starts on its own.
6. Relink: back as in 4, with no duplicate copy and no lost settings.
7. Install from the launcher, then start the game on its own: it works, and it knows it is the launcher's copy where that matters (who updates it).

## C. Updates
8. From inside the game, for each install kind: the new version is in place, one copy, the restart starts the new version, no loop. A Linux folder copy keeps its execute bit.
9. From the launcher, for a copy the launcher installed and for a linked copy.
10. From an older install (the shapes players have today): moved over correctly, with one registration and working shortcuts.
    The launcher's Setup and MechWarrior 3 alone's split the old shared AppId by the folder's shape (2026-11-28): launcher.md, The launcher's Setup.

## D. Original game files
11. Through the game: the kit's setup downloads (archive.org or compact source), or the player picks their own copy, from CHANGE.
12. Through the launcher: the same, and the result is shared, so the game started either way uses the same files.
13. Missing or broken files: the game and the launcher both send the player to the files screen. Neither starts a game that can't run. A start that dies at once shows the game's own error.

## E. Uninstall
14. From the launcher, and from Add/Remove (or deleting the app/folder): every page reflects it (no CHANGE for a game that isn't there). Saves and settings are kept, as the uninstall says.

## F. Where things go
15. One location per game, picked by the player: the program and its original files together, saves and settings in the user folder. The original game is never "installed"; the game only needs a copy it can read.

| | Program | Original files | Choices offered |
|---|---|---|---|
| Launcher, before (2026-11-28) | `<root>/<key>`; root = the picked folder, else the shared games folder | picked folder: `<folder>/install`; else the user folder's `install` (MW3, PM) or the kit's default, also the user folder (kit games: Revenge's went to `%APPDATA%\BattleTech\Revenge Rebuild\install`) | where the game goes (first DOWNLOAD only; INSTALL FROM A DOWNLOADED FILE forced the games folder), and a second CHANGE FOLDER for the files |
| Launcher, after (decided 2026-11-28, the family folder) | directly in `L`, the same shape as the game's own Setup and zip, so a game installed either way is one copy; L = `R/<game name>`, or the picked folder (`game_folder_in`: the pick itself when empty or this game's, else `<pick>/<game name>`) | `L/install`; an update swaps L's contents keeping `install` and the game's mark (the kit's `swap_in`, its stay list); kit games are given `--folder L` | one: where the game goes (first DOWNLOAD and INSTALL FROM A DOWNLOADED FILE), defaulting to `R/<game name>`; the files' line only says where |
| A player's own copy | | kit games: read where it is, remembered by path, the files screen if it moves; MW3 and PM: copied into `L/install` (the 1.2 patch is made while copying) | |
| Existing players | where it is | read where it is (MW3 and PM: `<games_mw3>/install`, then `install=`; kit games: their status's `where`); never downloaded again. A one-time move of files our own copying made is a later follow-up | |
| A game started alone (kit side) | its package's place | its own location's `install` (the folder above the program carrying its mark), not the user folder | |

**The family folder R** (2026-11-28): one folder per platform holding the launcher and one subfolder per game (its program and `install/`). Default per-user: Windows `%LOCALAPPDATA%\Programs\BattleTech` (all users: `Program Files\BattleTech`), Mac `/Applications/BattleTech` (`~/Applications/BattleTech` when that is not writable; the launcher is `BattleTech.app` there), Linux `~/BattleTech` (an AppImage may live anywhere; its files go to `~/BattleTech/<game>/install`). The player can always pick another place, and the last pick becomes the default: `battletech-root.txt` in the family's user folder (`%APPDATA%\BattleTech`, `~/Library/Application Support/BattleTech`, `${XDG_DATA_HOME:-~/.local/share}/BattleTech`), UTF-8 `root=`, `scope=user|all`, `by=`, `at=` lines, written by every install (the launcher's Setup, the games' Setups, the launcher installing a game, a game's first run) and read for every default; a root that is gone or not writable falls back to the platform default. Subfolder names: MechWarrior 3, Pirate's Moon, MechWarrior 1 Remake, MechWarrior 1 Rebuild, Inception Rebuild, Inception Remake, Revenge Rebuild. Who updates a copy: a Setup copy (`unins*` beside it) only its own Setup, through the game's `--update` when the launcher asks (G3); a launcher copy the launcher (`swap_in`); a legacy launcher copy in the old games folder (`<games folder>/<key>`) stays and updates where it is until the marker-gated move. The kit's DESIGN.md (The family folder) is the reference.

Each row: the result per game per kind, how it was proven (test name or the real run), and any bug found, with its fix. Real runs on the Windows test machine only with the exact steps cleared first.
