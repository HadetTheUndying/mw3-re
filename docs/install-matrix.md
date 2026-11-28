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
5. Unlink: the launcher forgets the copy without deleting it, and the game still starts on its own.
6. Relink: back as in 4, with no duplicate copy and no lost settings.
7. Install from the launcher, then start the game on its own: it works, and it knows it is the launcher's copy where that matters (who updates it).

## C. Updates
8. From inside the game, for each install kind: the new version is in place, one copy, the restart starts the new version, no loop. A Linux folder copy keeps its execute bit.
9. From the launcher, for a copy the launcher installed and for a linked copy.
10. From an older install (the shapes players have today): moved over correctly, with one registration and working shortcuts.

## D. Original game files
11. Through the game: the kit's setup downloads (archive.org or compact source), or the player picks their own copy, from CHANGE.
12. Through the launcher: the same, and the result is shared, so the game started either way uses the same files.
13. Missing or broken files: the game and the launcher both send the player to the files screen. Neither starts a game that can't run. A start that dies at once shows the game's own error.

## E. Uninstall
14. From the launcher, and from Add/Remove (or deleting the app/folder): every page reflects it (no CHANGE for a game that isn't there). Saves and settings are kept, as the uninstall says.

Each row: the result per game per kind, how it was proven (test name or the real run), and any bug found, with its fix. Real runs on the Windows test machine only with the exact steps cleared first.
