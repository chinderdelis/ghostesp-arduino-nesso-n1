#!/usr/bin/env bash
# Build the firmware and collect the binaries in dist/.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
# shellcheck disable=SC1091
. "${IDF_PATH:-$HOME/esp-idf}/export.sh"
cd GhostESP-src
mkdir -p build
cp configs/sdkconfig.nesso_n1 build/sdkconfig.defaults
printf '# CONFIG_FATFS_USE_DYN_BUFFERS is not set\n# CONFIG_ESP_GDBSTUB_ENABLED is not set\n' >> build/sdkconfig.defaults
rm -f build/sdkconfig
idf.py -B build -D SDKCONFIG=build/sdkconfig -D SDKCONFIG_DEFAULTS=build/sdkconfig.defaults build
mkdir -p "$root/dist"
cp build/bootloader/bootloader.bin "$root/dist/bootloader.bin"
cp build/partition_table/partition-table.bin "$root/dist/partitions.bin"
cp build/ota_data_initial.bin "$root/dist/ota_data_initial.bin"
cp build/Ghost_ESP_IDF.bin "$root/dist/firmware.bin"
cd "$root/dist"
python -m esptool --chip esp32c6 merge-bin -o Ghost_ESP_IDF_FULL.bin \
    --flash-mode dio --flash-size 16MB --flash-freq 80m \
    0x0 bootloader.bin 0x8000 partitions.bin 0x10000 ota_data_initial.bin 0x20000 firmware.bin
sha256sum bootloader.bin partitions.bin ota_data_initial.bin firmware.bin Ghost_ESP_IDF_FULL.bin > SHA256SUMS
