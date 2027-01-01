#include "lib_runner.h"
#include "board_config.h"
#include <DHT.h>

bool test_lib_init() {
  static DHT dht(TEST_PIN_DHT, DHT22); dht.begin(); return true;
}

int test_lib_check() {
  return 16;
}
