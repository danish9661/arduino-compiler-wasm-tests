#include "lib_runner.h"
#include "board_config.h"
#include <Bounce2.h>

bool test_lib_init() {
  static Bounce b; b.interval(10); return true;
}

int test_lib_check() {
  return 86;
}
