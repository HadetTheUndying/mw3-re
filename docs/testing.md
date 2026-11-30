# Tests

`build/launchertests` runs the launcher's tests; they need no game files. `MW3_TEST=a,b` runs only the
tests whose names contain one of those, `MW3_SKIP` leaves some out.

## The test ledger

A test that passed is not run again on the same code (2026-11-27).
`tools/test_ledger.py run build/launchertests --tests a,b --programs mw3launcher`
builds nothing. It fingerprints the code the test binary and the programs it starts are made from:
- every source, header and library Ninja lists for them;
- the files CMake writes into the build folder while configuring (games.json and sources.json built in as
  text), which no build step makes; Windows' version resources stay out;
- the build commands, without the version define;
- the compiler's version.
It skips each named test that already passed on that fingerprint, runs the rest in one process (`MW3_TEST`,
under `tests/differential/run_capped.py`), and adds each `ok` or `FAIL` to the ledger. Without `--tests` it covers
all of the binary's tests. `status` shows what passed on the current code. `--force` runs them anyway; it needs
`--reason "..."`, and its lines are marked forced with that reason. A run without `--tests` (a whole
binary), or one the ledger estimates at 30 minutes or more from each test's last recorded time, is refused unless
it has a `--reason` too; the reason goes on its lines, and every line records the test's time (`secs`). The ledger is `$MW3_TEST_LEDGER`, else the machine's shared one (`KEEP_LEDGER` in the
script), else `test-ledger.jsonl` in the build folder. The data the tests read is in the fingerprint too: every file
under `assets/`, always, and under each `--data` path. So are the scripts tests start (2026-11-30: a change to the
kit's `files_manifest.py` left its test marked passed): every `.py`, `.ps1` and `.sh` under `tools/` and
`extern/re-setup-kit/tools/`, all of them (which test starts which isn't recorded), the ledger itself left out. Editing
any such script marks the binaries' tests "not run on this code"; as with any change, run only the tests it reaches.
The game install (`game/`) is not. It reads Ninja builds
only (configure with `cmake -S . -B build -G Ninja`), and covers the test binaries that take `MW3_TEST`, not the tests ctest runs as CMake scripts.
`tools/test_ledger.py selftest` checks the tool itself.

### Per-test reach (measured 2026-11-29, not done)

The ledger's fingerprint covers a whole binary. A finer one by test file was tried: each test file's reach found from the
objects' symbols (`nm`), with static initializers followed through `objdump -dr`. The measured reach, as a share of the
binary's objects with the harness and initializers included:

| Binary | Test files | Median reach | Range |
|---|---|---|---|
| mw3tests | 57 | 77% | 77-80% |
| mw3pmtests | 62 | 76% | 76-78% |
| mw1tests (Remake) | 32 | 79% | 76-87% |
| rekit_tests | 15 | 8% | 8-31% |
| launchertests | 3 | 12% | 11-20% |

In the games the core is one cluster of about 75% of the objects: anything that touches `zgame::game()`, `zsnd::state()`
or the interpreter reaches it, and the PM and Remake harnesses call `zgame::set_game` themselves. So any edit there
still reruns every test, and the split was dropped. Instead, the ledger refuses a whole binary and a run estimated at 30
minutes or more without a `--reason`.
