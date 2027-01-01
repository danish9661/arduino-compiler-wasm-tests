#include "lib_runner.h"
#include "board_config.h"
#include <stdint.h>
#include <CircularBuffer.hpp>

bool test_lib_init() {
  CircularBuffer<int, 4> cb; cb.push(91); return cb.size() == 1;
}

int test_lib_check() {
  CircularBuffer<int, 4> cb; cb.push(91); return cb.first();
}
