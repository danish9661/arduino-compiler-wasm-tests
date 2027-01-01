#include "board_config.h"
#include "lib_runner.h"

void setup() {
  pinMode(TEST_PIN_LED, OUTPUT);
  digitalWrite(TEST_PIN_LED, HIGH);
  Serial.begin(TEST_SERIAL_BAUD);
  bool ok = test_lib_init();
  int code = test_lib_check();
  if (ok) {
    Serial.print("LIB_OK=");
    Serial.println(100);
    Serial.print("LIB_CHECK=");
    Serial.println(code);
  } else {
    Serial.println("LIB_FAIL");
  }
}

void loop() {
  delay(100);
}
