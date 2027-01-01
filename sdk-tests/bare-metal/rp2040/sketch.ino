#include "helper.h"
int main(void) {
  volatile int v = bm_compute(10, 12);
  (void)v;
  while (1) {}
  return 0;
}
