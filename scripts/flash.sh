#!/usr/bin/env bash
# Write the merged image at address 0. This erases the settings saved on the board.
set -euo pipefail
cd "$(dirname "$0")/.."
esptool --chip esp32c6 -p "${PORT:-/dev/ttyACM0}" write-flash 0x0 "${1:-dist/Ghost_ESP_IDF_FULL.bin}"
