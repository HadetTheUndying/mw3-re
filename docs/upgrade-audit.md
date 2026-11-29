# Upgrade audit: the launcher (2026-11-28, for 2.3.0)

The release gate: "make sure people's computers aren't cluttered with
garbage. remove the old one, transfer old saves over." Each point says what
was found, what was done and where it is checked. When in doubt, the data
is kept. The games' own audits live in their repos (mech3-re
`docs/upgrade-audit.md` and the others).

## 1. What a launcher-installed game made beside its program

**Found and fixed.** Up to 2.2.0 a launcher copy lived in `games/<key>` (or
INSTALL TO's `<picked>/<key>`), with `install/`, `music/`, `video/` and
whatever the game wrote there beside its program. From 2.3.0 the program
goes directly in the game's folder L, and an older copy moves into L at its
next UPDATE (docs/launcher.md, The game's folder):

- its data is copied into L, checked file by file (SHA-256), and only then
  is the older copy removed, once the new one answers `--status` ready. So
  converted movies and copied game files are never made again, and never
  orphaned;
- data is what the older copy's `rebuild-files.sha256` doesn't list (without
  one, what the new copy lacks), plus `install/`, `music/` and `video/`
  always;
- if L already holds a name that differs (another rip in `music/`), the older
  copy stays whole and the log says so. If L holds files not ours, the
  update stays in the older place;
- the game's `install=` follows before the older copy goes;
- an older games folder left with nothing but its mark goes too.

The same carry covers in-place updates in either layout. Tests:
`sdl_program_launcher_moves_its_copies_into_the_game_folder` (8 cases),
`sdl_games_move_leaves_no_bare_games_folder`, with breaks.

## 2. The launcher's own data across 1.x and 2.x

**Found: read or carried already; one stale cache fixed.**

- **Settings and logs:** the user folder `BattleTech/MechWarrior 3`
  (`mw3launcher.log`, the launcher's lines in `mw3.cfg`, the
  `data-folder.txt` pointer), shared with MechWarrior 3. 1.x's
  `MicroProse/<Game>` is moved once (`rekit::data_folder::family_move`).
  Pirate's Moon's nested folder is adopted by mw3pm itself.
- **Records:** `games_<key>=` and `pm_install=` in `mw3.cfg` are read at
  every start. The family root record is `rekit::read_family_root`.
- **Games folder:** 1.3.x's `MicroProse/BattleTech/games` is renamed once to
  `BattleTech/games`, and `MicroProse` is removed when empty
  (`sdl_games.cpp`). From 2.3.0 its copies move into their L (point 1).
- **"MechWarrior 3 Rebuild":** only ever the window title and the Windows
  product name, never a folder. The Windows Setup takes over the old shared
  AppId's folder under its old default name (`installer.iss`, its head) and
  removes the old shortcuts (`[InstallDelete]`).
- **Caches:**
  - game downloads (`MW3-Rebuild-games`) and original-file downloads
    (`MW3-Rebuild-originals`) were removed after each install already, and
    stale disk-image mounts at the start (`clear_old_mounts`);
  - **fixed:** the launcher's own downloaded update (`MW3-Rebuild-update`)
    stayed in the temp folder. It is now removed at the start once it is an
    hour old (covered by the moves test, with a break);
  - **fixed:** an install left the empty `MW3-Rebuild-games` folder behind
    (seen in the Mac run of point 5). It goes with its download now, and at
    the start an hour-old file a crash left in it, or in a marked
    `MW3-Rebuild-originals`, goes with its folder. An unmarked
    `MW3-Rebuild-originals` is not the launcher's and is kept (the moves
    test, two breaks).

## 3. The launcher's self-update leaves no old copy

**Found and fixed.**

- **Windows Setup:** an upgrade in place under the same AppId; the
  downloaded Setup is cleared as in point 2.
- **Portable zip:** replaced files are listed and removed now or at the next
  start (`clear_update_leftovers`).
- **Mac app and AppImage:** `swap_in` removes `.old` and `.new`. When that
  removal failed, they stayed until the next update. **Fixed:** they are
  removed at the start too, only when they are ours (an AppImage file, or a
  folder holding our launcher).

## 4. A launcher remove never deletes player-placed files

**Checked, and fixed for games.**

- **The Windows uninstaller** removes only what it installed. `{app}` goes
  only when empty, so a game's subfolders stay, and `%APPDATA%\BattleTech`
  stays.
- **A game's UNINSTALL** in the launcher (fixed, 2.3.0):
  - in L, it takes the record, the program and its file list, and leaves
    `install/`, `music/`, `video/` and anything the game wrote;
  - in an older `games/<key>`, a non-empty `install/`, `music/` or `video/`
    keeps the folder, and only the program goes;
  - a bare L goes with its marks.
- Test: `sdl_games_uninstall_keeps_the_players_files`, with each of the
  three folders alone in both layouts, plus breaks.
- Converted movies (`video/`) are kept too, though they could be made
  again: when in doubt, keep.

## 5. An upgrade test from launcher 2.2.0 with installed games and a save

**Done in process and end to end on the Mac; on the PC: planned.**

- The moves test plants 2.2.0's layout (`games/btech` with game files, a
  music rip and a file the game wrote), and UPDATE moves it into L with
  everything checked.
- End to end (2026-11-28, scratch HOME, write dir, games folder and temp):
  the released 2.2.0 Mac app (its SHA256SUMS checked) installed MechWarrior 3
  1.8.1 into `games/mw3`; a music rip, a file the game wrote and a pilot in
  the write dir were planted; 2.3.0 then updated it to the released 1.8.2,
  into `games/MechWarrior 3`, carrying `music/` and the file over checked,
  and removed `games/mw3` once 1.8.2 answered ready. The pilot was not
  touched. One leftover was found and fixed (point 2: the empty download
  folder).
- Saves live in the user folder, which an update never touches. The
  Setup-level upgrade from the released 2.2.0 Setup with a planted pilot is
  a case in the PC `game_setup_cases` run.
