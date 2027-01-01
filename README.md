# arduino-compiler-wasm-tests

Full **L1 (compile)** + **L2 (real emulator boot)** multi-file verification suite for [`danish9661/arduino-compiler-wasm`](https://github.com/danish9661/arduino-compiler-wasm).

## Coverage

- **70 boards** across all 6 families (`avr`, `renesas`, `rp2040`, `esp32-xtensa`, `esp32-rv32`, `stm32` split into 4 shards)
- **101 multi-file sketches per board**:
  - `sketches/001-*` through `sketches/100-*`: 100 catalog libraries from `data/top-100-libraries.json`
  - `sketches/101-zip-upload/`: custom multi-file library packaged as `ZipTestLib.zip` (tested via `#zip-file` → `#resolve` on WASM backends and `cli-libs/ZipTestLib/` on `arduino-cli`)
  - Every sketch is multi-file (`sketch.ino`, `board_config.h`, `lib_runner.h`, `lib_runner.cpp`, `meta.json`) with optional board-specific overrides under `overrides/<board-slug>/`
- **3 compilers per board × sketch**: `Clang-WASM`, `GCC-WASM`, and native `arduino-cli` (`70 × 101 × 3 = 21,210` builds)
- **Real production downloads**: no local bundle mirror or CORS bypass — Playwright streams bundles directly through `https://arduino-wasm-proxy.muhd-danish9661.workers.dev` with full CORS and SHA-256 verification
- **Real emulator boots**: `avr8js` (AVR), `uno-r4-emulator` (Renesas), `pico-emu` (RP2040/RP2350), `esp32-emu` (ESP32), and `stm32-emu` (STM32)
- **Multi-file SDK suite** (`sdk-tests/`): PlatformIO, Zephyr, and bare-metal SDKs (`picosdk`, `stm32cube`, `espidf`)

## Workflows (9 + 1)

Each of the 9 board workflows runs **2 parallel jobs** (Job A: `clang-wasm`, Job B: `gcc-wasm` + `arduino-cli` = **18 concurrent jobs total**, under GitHub Actions' 20-job cap):

| Workflow | Boards | Emulator |
|---|---:|---|
| `.github/workflows/verify-avr.yml` | 4 | `avr8js` |
| `.github/workflows/verify-renesas.yml` | 2 | `uno-r4-emulator` |
| `.github/workflows/verify-rp2040.yml` | 5 | `pico-emu` |
| `.github/workflows/verify-esp32-xtensa.yml` | 2 | `esp32-emu` |
| `.github/workflows/verify-esp32-rv32.yml` | 6 | `esp32-emu` |
| `.github/workflows/verify-stm32-1.yml` | 13 | `stm32-emu` |
| `.github/workflows/verify-stm32-2.yml` | 13 | `stm32-emu` |
| `.github/workflows/verify-stm32-3.yml` | 13 | `stm32-emu` |
| `.github/workflows/verify-stm32-4.yml` | 12 | `stm32-emu` |
| `.github/workflows/verify-sdks.yml` | 6 families | PlatformIO, Zephyr, bare-metal SDKs |

## Shared runner

All 10 workflows invoke `scripts/l1-l2-verify.mjs` from `danish9661/arduino-compiler-wasm` so runner updates happen in one place.

```bash
node scripts/l1-l2-verify.mjs --family esp32-xtensa --backend clang --tests-dir /path/to/arduino-compiler-wasm-tests --emu-dir /path/to/esp32-emu
```

## Board-specific overrides

Drop a replacement file under `sketches/<id>/overrides/<board-slug>/` (e.g. `sketches/101-zip-upload/overrides/esp32-esp32-esp32/board_config.h`). It overrides only that file for that board while sharing everything else across all 70 boards.
