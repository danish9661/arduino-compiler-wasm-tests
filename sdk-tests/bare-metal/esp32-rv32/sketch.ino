#include "helper.h"
extern "C" void app_main(void) {
  volatile int v = bm_compute(10, 12);
  (void)v;
}
