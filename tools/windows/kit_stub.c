/* A stand-in game on the setup kit's contract, for setup_cases.ps1's case 20 (the launcher's redirect of a kit
   game's output to <key>-output.log, docs/launcher.md). The same answers as the shell script of
   sdl_program_launcher_says_why_a_game_failed_at_its_start on the Mac: its status ready, its setup's description, and
   started plain a few lines on stdout and, with KIT_STUB_FAILS=1, one on stderr and exit 1.
   Build: cl /nologo /O2 kit_stub.c (or clang-cl). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char** argv) {
  if (argc > 1 && strcmp(argv[1], "--status") == 0) {
    puts("{\"kit\": 1, \"game\": \"inception\", \"version\": \"0.2.0\", \"files\": {\"state\": \"ready\"}, "
         "\"first_run\": {\"pending\": []}, \"needs\": [], \"note\": \"\", \"setup\": 1}");
    return 0;
  }
  if (argc > 2 && strcmp(argv[1], "--setup") == 0 && strcmp(argv[2], "--describe") == 0) {
    puts("{\"done\": true, \"ok\": true, \"title\": \"T\", \"pick_words\": \"a download\", \"find_sub\": "
         "\"A download (.zip)\", \"find_words\": \"Show us your own copy.\"}");
    return 0;
  }
  puts("chi 0.2.0 starting");
  puts("chi: loading the game files");
  fflush(stdout);
  const char* fails = getenv("KIT_STUB_FAILS");
  if (fails && strcmp(fails, "1") == 0) {
    fputs("chi: cannot open INCEPT.DAT: no such file\n", stderr);
    return 1;
  }
  puts("chi: goodbye");
  return 0;
}
