# Flashing

The board appears as `/dev/ttyACM0` on Linux (check with `ls -l /dev/serial/by-id`).
Commands use esptool 5; on esptool 4 the names use underscores (`write_flash`).

## Back up first

```sh
esptool -p /dev/ttyACM0 read-flash 0 0x1000000 nesso-backup.bin
esptool -p /dev/ttyACM0 verify-flash 0 nesso-backup.bin
```

A backup can contain saved passwords. Do not share it.

## Merged image

```sh
esptool --chip esp32c6 -p /dev/ttyACM0 write-flash 0x0 Ghost_ESP_IDF_FULL.bin
```

This erases the settings saved on the board.

## Separate images

| File | Address |
|---|---|
| `bootloader.bin` | 0x0 |
| `partitions.bin` | 0x8000 |
| `ota_data_initial.bin` | 0x10000 |
| `firmware.bin` | 0x20000 |

Flash settings: mode `dio`, size 16 MB, frequency 80 MHz.

## Restore

```sh
esptool -p /dev/ttyACM0 write-flash 0 nesso-backup.bin
esptool -p /dev/ttyACM0 verify-flash 0 nesso-backup.bin
```
