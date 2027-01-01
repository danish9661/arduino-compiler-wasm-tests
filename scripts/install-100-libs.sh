#!/usr/bin/env bash
# Installs the catalog libraries from arduino-compiler-wasm data/top-100-libraries.json.
# Core built-ins (EEPROM, HID, SoftwareSerial, SPI, Wire) ship with each board core.
set -u
OK=0; MISS=0
if arduino-cli lib install "Servo" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Servo"; fi
if arduino-cli lib install "LiquidCrystal" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: LiquidCrystal"; fi
if arduino-cli lib install "Stepper" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Stepper"; fi
if arduino-cli lib install "SD" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: SD"; fi
if arduino-cli lib install "FastLED" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: FastLED"; fi
if arduino-cli lib install "Adafruit NeoPixel" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit NeoPixel"; fi
if arduino-cli lib install "Adafruit GFX Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit GFX Library"; fi
if arduino-cli lib install "Adafruit SSD1306" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit SSD1306"; fi
if arduino-cli lib install "Adafruit BusIO" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit BusIO"; fi
if arduino-cli lib install "Adafruit Unified Sensor" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit Unified Sensor"; fi
if arduino-cli lib install "DHT sensor library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: DHT sensor library"; fi
if arduino-cli lib install "ArduinoJson" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoJson"; fi
if arduino-cli lib install "PubSubClient" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: PubSubClient"; fi
if arduino-cli lib install "IRremote" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: IRremote"; fi
if arduino-cli lib install "U8glib" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: U8glib"; fi
if arduino-cli lib install "U8g2" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: U8g2"; fi
if arduino-cli lib install "NeoPixelBus by Makuna" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: NeoPixelBus by Makuna"; fi
if arduino-cli lib install "Adafruit BME280 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit BME280 Library"; fi
if arduino-cli lib install "Adafruit BMP280 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit BMP280 Library"; fi
if arduino-cli lib install "Adafruit SHT31 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit SHT31 Library"; fi
if arduino-cli lib install "Adafruit MCP9808 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit MCP9808 Library"; fi
if arduino-cli lib install "Adafruit ADS1X15" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit ADS1X15"; fi
if arduino-cli lib install "Adafruit Motor Shield V2" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit Motor Shield V2"; fi
if arduino-cli lib install "Adafruit Wave Shield" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit Wave Shield"; fi
if arduino-cli lib install "CapacitiveSensor" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: CapacitiveSensor"; fi
if arduino-cli lib install "TimerOne" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: TimerOne"; fi
if arduino-cli lib install "TimerThree" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: TimerThree"; fi
if arduino-cli lib install "EnableInterrupt" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: EnableInterrupt"; fi
if arduino-cli lib install "NewPing" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: NewPing"; fi
if arduino-cli lib install "OneWire" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: OneWire"; fi
if arduino-cli lib install "DallasTemperature" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: DallasTemperature"; fi
if arduino-cli lib install "RTClib" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: RTClib"; fi
if arduino-cli lib install "Time" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Time"; fi
if arduino-cli lib install "ArduinoHttpClient" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoHttpClient"; fi
if arduino-cli lib install "WiFiNINA" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: WiFiNINA"; fi
if arduino-cli lib install "WiFiEsp" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: WiFiEsp"; fi
if arduino-cli lib install "Adafruit ILI9341" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit ILI9341"; fi
if arduino-cli lib install "Adafruit ST7735 and ST7789 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit ST7735 and ST7789 Library"; fi
if arduino-cli lib install "Adafruit RGB LCD Shield Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit RGB LCD Shield Library"; fi
if arduino-cli lib install "Adafruit PN532 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit PN532 Library"; fi
if arduino-cli lib install "Adafruit VS1053 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit VS1053 Library"; fi
if arduino-cli lib install "SparkFun BME280" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: SparkFun BME280"; fi
if arduino-cli lib install "Sensirion SHT31" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Sensirion SHT31"; fi
if arduino-cli lib install "Arduino Modbus" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Arduino Modbus"; fi
if arduino-cli lib install "Arduino MQTT" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Arduino MQTT"; fi
if arduino-cli lib install "WiFi" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: WiFi"; fi
if arduino-cli lib install "Ethernet" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Ethernet"; fi
if arduino-cli lib install "ArduinoBLE" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoBLE"; fi
if arduino-cli lib install "ArduinoMqttClient" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoMqttClient"; fi
if arduino-cli lib install "WiFi101" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: WiFi101"; fi
if arduino-cli lib install "WiFiManager" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: WiFiManager"; fi
if arduino-cli lib install "GSM" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: GSM"; fi
if arduino-cli lib install "TinyGSM" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: TinyGSM"; fi
if arduino-cli lib install "ArduinoIoTCloud" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoIoTCloud"; fi
if arduino-cli lib install "ArduinoECCX08" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoECCX08"; fi
if arduino-cli lib install "ArduinoBearSSL" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoBearSSL"; fi
if arduino-cli lib install "WebSockets" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: WebSockets"; fi
if arduino-cli lib install "ESPAsyncWebServer" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ESPAsyncWebServer"; fi
if arduino-cli lib install "AsyncTCP" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: AsyncTCP"; fi
if arduino-cli lib install "AsyncMqttClient" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: AsyncMqttClient"; fi
if arduino-cli lib install "ThingSpeak" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ThingSpeak"; fi
if arduino-cli lib install "Blynk" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Blynk"; fi
if arduino-cli lib install "Adafruit MQTT Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit MQTT Library"; fi
if arduino-cli lib install "Adafruit FONA Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit FONA Library"; fi
if arduino-cli lib install "Adafruit GPS Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit GPS Library"; fi
if arduino-cli lib install "TinyGPSPlus" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: TinyGPSPlus"; fi
if arduino-cli lib install "NeoGPS" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: NeoGPS"; fi
if arduino-cli lib install "RTCZero" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: RTCZero"; fi
if arduino-cli lib install "Arduino Low Power" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Arduino Low Power"; fi
if arduino-cli lib install "ArduinoOTA" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: ArduinoOTA"; fi
if arduino-cli lib install "SdFat" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: SdFat"; fi
if arduino-cli lib install "DS3231" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: DS3231"; fi
if arduino-cli lib install "TFT_eSPI" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: TFT_eSPI"; fi
if arduino-cli lib install "lvgl" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: lvgl"; fi
if arduino-cli lib install "MsTimer2" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: MsTimer2"; fi
if arduino-cli lib install "SimpleTimer" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: SimpleTimer"; fi
if arduino-cli lib install "AccelStepper" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: AccelStepper"; fi
if arduino-cli lib install "Adafruit PWM Servo Driver Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit PWM Servo Driver Library"; fi
if arduino-cli lib install "Keypad" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Keypad"; fi
if arduino-cli lib install "Encoder" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Encoder"; fi
if arduino-cli lib install "Bounce2" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Bounce2"; fi
if arduino-cli lib install "AltSoftSerial" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: AltSoftSerial"; fi
if arduino-cli lib install "TM1637" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: TM1637"; fi
if arduino-cli lib install "LedControl" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: LedControl"; fi
if arduino-cli lib install "Streaming" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Streaming"; fi
if arduino-cli lib install "CircularBuffer" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: CircularBuffer"; fi
if arduino-cli lib install "Adafruit DotStar" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit DotStar"; fi
if arduino-cli lib install "WS2812FX" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: WS2812FX"; fi
if arduino-cli lib install "Adafruit MPU6050" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit MPU6050"; fi
if arduino-cli lib install "Adafruit LIS3DH" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit LIS3DH"; fi
if arduino-cli lib install "Adafruit TSL2591 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit TSL2591 Library"; fi
if arduino-cli lib install "Adafruit APDS9960 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit APDS9960 Library"; fi
if arduino-cli lib install "Adafruit BNO055" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit BNO055"; fi
if arduino-cli lib install "Adafruit BME680 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit BME680 Library"; fi
if arduino-cli lib install "Adafruit VEML7700 Library" >/dev/null 2>&1; then OK=$((OK+1)); else MISS=$((MISS+1)); echo "MISS: Adafruit VEML7700 Library"; fi
echo "Installed $OK libraries ($MISS unavailable in Library Manager index)"
