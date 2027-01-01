#include "lib_runner.h"
#include "board_config.h"
#include <SPI.h>

bool test_lib_init() {
  SPI.begin(); return true;
}

int test_lib_check() {
  return (int)TEST_PIN_CS;
}
