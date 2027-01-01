#include "lib_runner.h"
#include "board_config.h"
#include <Adafruit_NeoPixel.h>

bool test_lib_init() {
  static Adafruit_NeoPixel strip(1, TEST_PIN_LED, NEO_GRB + NEO_KHZ800); strip.begin(); return true;
}

int test_lib_check() {
  return 11;
}
