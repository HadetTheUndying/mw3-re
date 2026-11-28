# Launcher 2.0.0 (2026-11-27)

A launcher release, with new versions of the games beside it: MechWarrior 3
1.7.0, Pirate's Moon 1.3.0 and MechWarrior 1 Remake 1.1.5. After updating the
launcher, press UPDATE ALL. (Launcher 1.9.0 was not released; its changes are
here too.)

## Your game files and downloads

- The games set themselves up from your own copy: an installed copy, the
  original disc or a disc image. To pick the copy a game uses, press the
  gear, then GAME FILES > CHANGE.
- A MechWarrior 3 or Pirate's Moon disc in a drive is found and used first.
- A dropped download picks up where it stopped instead of starting over: it
  is tried again 5 seconds later, up to five times while each try gets
  further.

## One progress bar

- Each press of DOWNLOAD, UPDATE or UPDATE ALL, and the launcher's own update,
  shows one bar and one line for everything it fetches. For example: "MechWarrior 3: 287 of 668 MB ·
  4.1 MB/s · about 2 min left", with a smaller line naming the part under way.
- "waiting for the server..." shows when no data has arrived for 10 seconds.
- CANCEL keeps what is already installed.

## The games list

- The list has headings: BUILT ON MECHWARRIOR 3 (MechWarrior 3, Pirate's Moon,
  the MechWarrior 1 Remake) and THE ORIGINAL DOS GAMES (MechWarrior 1,
  Inception and the games still coming).
- A newer games list is put in use as soon as the launcher fetches it, with no
  restart. The launcher fetches it at start, on CHECK FOR UPDATES, after an
  install or update, and every 4 hours, and waits while an install is running.
- Offline, only your installed games are listed. With none installed, the
  list says to check your connection or firewall and press CHECK FOR UPDATES.

## Fixed

- The launcher could crash as it quit after the computer's sound output
  changed while it was open (headphones or a headset plugged in or out), a
  1.8.0 report. Its menu sounds now share one audio device, and it uses SDL
  3.4.20, which fixes the crash.
- Its log is written as it goes, so a crash keeps every line.

## A settings file

- The launcher's timings and a few preferences are in
  `launcher-settings.json`, which comes with it: how long it waits for each
  server and program, when a slow download is given up, how often the games
  list is fetched, the window's size at start, vsync, and the menu sounds'
  volume. Each is listed at its default with its range. To change one, copy
  the file into the launcher's data folder (where `mw3launcher.log` is) and
  edit the copy: a value out of range is held to the nearest end, anything
  else wrong falls back to the default, and the log says which. Nothing in
  it can change what the launcher trusts (where it downloads from, the
  checksums or signatures).

## Upgrading

Press UPDATE AVAILABLE in your launcher, or install over it, then UPDATE ALL.
Your games, saves and settings stay as they are.
