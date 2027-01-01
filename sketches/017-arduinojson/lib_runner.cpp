#include "lib_runner.h"
#include "board_config.h"
#include <ArduinoJson.h>

bool test_lib_init() {
  JsonDocument doc; doc["ok"] = true; doc["id"] = 17; return doc["ok"].as<bool>();
}

int test_lib_check() {
  JsonDocument doc; doc["v"] = 17; return doc["v"].as<int>();
}
