#include "lib_runner.h"
#include "board_config.h"
#include <OneWire.h>

bool test_lib_init() {
  static OneWire ow(TEST_PIN_ONEWIRE); (void)ow; return true;
}

int test_lib_check() {
  return 35;
}
