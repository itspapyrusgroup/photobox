#include "my_application.h"

#include <sys/resource.h>

// Batas bawaan 1024 file terbuka per proses sempit untuk aplikasi yang membuka kamera USB, webcam, dan banyak koneksi.
// Naikkan batas lunak ke batas keras (maks 65536). Ini hanya memberi ruang; kebocoran tetap harus diperbaiki.
static void raise_open_file_limit() {
  struct rlimit limit;
  if (getrlimit(RLIMIT_NOFILE, &limit) != 0) return;
  const rlim_t wanted = 65536;
  const rlim_t target = limit.rlim_max < wanted ? limit.rlim_max : wanted;
  if (limit.rlim_cur >= target) return;
  limit.rlim_cur = target;
  setrlimit(RLIMIT_NOFILE, &limit);
}

int main(int argc, char** argv) {
  raise_open_file_limit();
  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
