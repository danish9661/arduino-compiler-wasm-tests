#include "lib_runner.h"
#include "board_config.h"
#include <RTClib.h>

bool test_lib_init() {
  DateTime dt(2027, 1, 1, 0, 0, 0); return dt.year() == 2027;
}

int test_lib_check() {
  DateTime dt(2027, 1, 1, 0, 0, 0); return dt.day() + 36;
}
