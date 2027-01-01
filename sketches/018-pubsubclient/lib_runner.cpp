#include "lib_runner.h"
#include "board_config.h"
#include <PubSubClient.h>

bool test_lib_init() {
  static PubSubClient client; (void)client; return true;
}

int test_lib_check() {
  return 18;
}
