#include "lib_runner.h"
#include "board_config.h"
#include <Stepper.h>

bool test_lib_init() {
  static Stepper st(64, TEST_PIN_D4, TEST_PIN_D5, TEST_PIN_D6, TEST_PIN_D7); st.setSpeed(10); return true;
}

int test_lib_check() {
  return 8;
}
