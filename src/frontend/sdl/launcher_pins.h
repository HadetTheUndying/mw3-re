#pragma once
// The player's taskbar pins to this launcher, kept pointing at it (2026-11-30; docs/launcher.md, Pins). A Setup
// repoints the pins it can itself (installer.iss, RepointPins); one run over the shoulder (another account's
// administrator) leaves the starting user's pins alone, so a launcher that moved between Program Files and
// AppData\Local\Programs finds them going to the old, removed copy and points them here at its next start.
#include <string>

namespace sdlfe::pins {

// A pin to `target` goes to `own_exe` now: it names this program (mw3launcher.exe, in any case) in a folder that no
// longer has it, and that folder is not this one.
bool needs_repoint(const std::string& target, bool target_exists, const std::string& own_exe);

// Every shortcut in `dir` that needs_repoint, pointed at `own_exe` (its working folder too, and its icon when that
// was the old program's), each one said; the number changed. Windows only: elsewhere none.
int repoint_missing(const std::string& dir, const std::string& own_exe);

// The folder to look in at the start: MW3_PINS_DIR (checks) when set; else the user's own taskbar pins
// (%APPDATA%\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar), but never for a twin (a stand-in
// MW3_LAUNCHER_APP_ID), whose pins are a check's. Empty: none to look at (and everywhere but Windows).
std::string start_dir();

}  // namespace sdlfe::pins
