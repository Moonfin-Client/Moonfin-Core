#include <malloc.h>

#include "my_application.h"

int main(int argc, char** argv) {
  // GTK can allocate a window-sized buffer for every frame. Above 32 MiB, glibc
  // maps and unmaps it each time, and the page faults make large windows slow.
  // 128 MiB fits a 7680x4320 buffer. Both are needed, since setting either one
  // turns off glibc's own tuning of both.
  mallopt(M_MMAP_THRESHOLD, 128 * 1024 * 1024);
  mallopt(M_TRIM_THRESHOLD, 128 * 1024 * 1024);
  // Each play starts about twenty threads, and with that trim threshold every
  // arena they land in keeps its peak. Four held flat where the default of
  // eight per core grew by about 30 MiB a play.
  mallopt(M_ARENA_MAX, 4);

  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
