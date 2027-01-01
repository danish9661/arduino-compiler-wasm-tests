#pragma once
#include <Arduino.h>

// Cross-family pin and bus configuration shared across all 70 boards.
// Individual boards with special pinouts can override this file under overrides/<board-slug>/board_config.h.
#ifndef TEST_SERIAL_BAUD
#  if defined(ARDUINO_ARCH_AVR)
#    define TEST_SERIAL_BAUD 9600
#  else
#    define TEST_SERIAL_BAUD 115200
#  endif
#endif

#ifndef TEST_PIN_LED
#  ifdef LED_BUILTIN
#    define TEST_PIN_LED LED_BUILTIN
#  else
#    define TEST_PIN_LED 2
#  endif
#endif

#if defined(ARDUINO_ARCH_AVR)
#  define TEST_PIN_CS       10
#  define TEST_PIN_DHT      2
#  define TEST_PIN_ONEWIRE  3
#  define TEST_PIN_RS       7
#  define TEST_PIN_EN       6
#  define TEST_PIN_D4       5
#  define TEST_PIN_D5       4
#  define TEST_PIN_D6       3
#  define TEST_PIN_D7       2
#elif defined(ARDUINO_ARCH_ESP32)
#  define TEST_PIN_CS       5
#  define TEST_PIN_DHT      4
#  define TEST_PIN_ONEWIRE  15
#  define TEST_PIN_RS       12
#  define TEST_PIN_EN       13
#  define TEST_PIN_D4       14
#  define TEST_PIN_D5       27
#  define TEST_PIN_D6       26
#  define TEST_PIN_D7       25
#elif defined(ARDUINO_ARCH_RP2040)
#  define TEST_PIN_CS       17
#  define TEST_PIN_DHT      15
#  define TEST_PIN_ONEWIRE  14
#  define TEST_PIN_RS       12
#  define TEST_PIN_EN       11
#  define TEST_PIN_D4       10
#  define TEST_PIN_D5       9
#  define TEST_PIN_D6       8
#  define TEST_PIN_D7       7
#else
#  define TEST_PIN_CS       10
#  define TEST_PIN_DHT      2
#  define TEST_PIN_ONEWIRE  3
#  define TEST_PIN_RS       7
#  define TEST_PIN_EN       6
#  define TEST_PIN_D4       5
#  define TEST_PIN_D5       4
#  define TEST_PIN_D6       3
#  define TEST_PIN_D7       2
#endif
