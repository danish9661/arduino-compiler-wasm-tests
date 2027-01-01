#include "lib_runner.h"
#include "board_config.h"
#include <Servo.h>

bool test_lib_init() {
  static Servo s; (void)s; return true;
}

int test_lib_check() {
  return 6;
}
