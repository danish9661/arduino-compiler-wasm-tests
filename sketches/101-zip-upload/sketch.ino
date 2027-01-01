#include "board_config.h"
#include "lib_runner.h"

void setup() {
  pinMode(TEST_PIN_LED, OUTPUT);
  digitalWrite(TEST_PIN_LED, HIGH);
  Serial.begin(TEST_SERIAL_BAUD);
  Serial.print("ZIP_OK=");
  Serial.println(run_zip_check());
}

void loop() {
  delay(100);
}
