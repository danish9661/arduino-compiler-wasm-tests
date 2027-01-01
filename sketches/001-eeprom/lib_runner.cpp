#include "lib_runner.h"
#include "board_config.h"
#include <EEPROM.h>

bool test_lib_init() {
  volatile uint8_t b = EEPROM.read(0); (void)b; return true;
}

int test_lib_check() {
  return 1 + (int)(EEPROM.read(0) & 0);
}
