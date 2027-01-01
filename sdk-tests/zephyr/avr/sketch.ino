#include <zephyr/kernel.h>
#include "helper.h"
void setup() {
  volatile int v = sdk_zep_calc(21);
  (void)v;
}
void loop() {}
