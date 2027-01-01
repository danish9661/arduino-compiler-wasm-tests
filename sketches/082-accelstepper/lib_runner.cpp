#include "lib_runner.h"
#include "board_config.h"
#include <AccelStepper.h>

bool test_lib_init() {
  static AccelStepper st(AccelStepper::DRIVER, TEST_PIN_D4, TEST_PIN_D5); st.setMaxSpeed(100.0f); return true;
}

int test_lib_check() {
  return 82;
}
