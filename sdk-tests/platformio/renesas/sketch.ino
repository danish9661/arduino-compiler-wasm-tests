#include "board_config.h"
#include "helper.h"
void setup() {
  pinMode(TEST_PIN_LED, OUTPUT);
  Serial.begin(TEST_SERIAL_BAUD);
  Serial.print("PIO_OK=");
  Serial.println(sdk_pio_add(19, 23));
}
void loop() {}
