#include "lib_runner.h"
#include "board_config.h"
#include <Wire.h>

bool test_lib_init() {
  Wire.begin(); return true;
}

int test_lib_check() {
  return 5;
}
