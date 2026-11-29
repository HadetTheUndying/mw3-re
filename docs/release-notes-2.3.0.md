# Launcher 2.3.0 (draft)

Draft: lines are added here as the work lands, and the release fills in the
rest.

## New

- **A game you installed yourself updates where it is.** A game set up with
  its own Setup, or one you unpacked, now updates itself when you press its
  UPDATE in the launcher. The launcher no longer puts a second copy in its
  own folder. (For games released from now on.)
- **A game installed in the BattleTech folder by its own Setup or from its
  dmg is found and linked,** wherever the BattleTech folder was put.

## Fixed

- **Games started from the launcher now leave updates to it.** They no
  longer run their own update check or show their own update prompt.
- **A game started from the launcher that crashes says so again.** Since
  1.3.0 neither program showed the crash box; the reason was only in the log.

- **INSTALL TO for Revenge Rebuild** names its folder right. It read past
  the end of a table of six game names.

- **Each game now lives in a folder of its own, named after it**, in the
  BattleTech folder or wherever INSTALL TO put it. A game the launcher
  installed before moves there at its next update. Your game files, music,
  movies and anything the game kept beside its program are copied across
  and checked first; only then is the old copy removed, so nothing is left
  behind and nothing of yours is lost. If the new folder holds something
  else, the update stays where the game was and the log says why.
- **UNINSTALL removes only the program.** Your game files, music rips and
  movies stay in the game's folder.
- **Old downloads are cleared.** The launcher's own downloaded updates no
  longer stay in the temporary folder.

## Upgrading

Press UPDATE AVAILABLE in your launcher, or install over it. Your games,
saves and settings stay as they are.
