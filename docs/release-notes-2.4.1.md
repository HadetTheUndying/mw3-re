# Launcher 2.4.1 (2026-12-03)

A fix for updating a portable launcher on Windows.

## Fixes

- **Windows: a program the launcher starts holds none of its open files.** A game's version check started while a
  portable launcher was updating itself could hold the file the update had just written, and the update stopped with
  "used by another process". The games' checks, setups and starts now get none of the launcher's files.

Released with MechWarrior 3 1.10.0, Pirate's Moon 1.6.0 and MechWarrior 1 Remake 1.4.0, each its own update.
