#include <malloc.h>

#include "my_application.h"

int main(int argc, char** argv) {
  // GTK can allocate a window-sized buffer for every frame. Above 32 MiB, glibc
  // maps and unmaps it each time, and the page faults make large windows slow.
  // 128 MiB fits a 7680x4320 buffer. Both are needed, since setting either one
  // turns off glibc's own tuning of both.
  mallopt(M_MMAP_THRESHOLD, 128 * 1024 * 1024);
  mallopt(M_TRIM_THRESHOLD, 128 * 1024 * 1024);

  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
