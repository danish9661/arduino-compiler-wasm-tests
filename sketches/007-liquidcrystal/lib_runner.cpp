#include "lib_runner.h"
#include "board_config.h"
#include <LiquidCrystal.h>

bool test_lib_init() {
  static LiquidCrystal lcd(TEST_PIN_RS, TEST_PIN_EN, TEST_PIN_D4, TEST_PIN_D5, TEST_PIN_D6, TEST_PIN_D7); (void)lcd; return true;
}

int test_lib_check() {
  return 7;
}
