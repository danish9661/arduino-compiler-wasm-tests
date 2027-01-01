#include "lib_runner.h"
#include "board_config.h"
#include <TinyGPS++.h>

bool test_lib_init() {
  static TinyGPSPlus gps; gps.encode('$'); return true;
}

int test_lib_check() {
  return 71;
}
