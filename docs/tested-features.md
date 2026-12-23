# Tested features

All tests were run on one Arduino Nesso N1.

## Tested on 2026-12-22

| Feature | How |
|---|---|
| Display in landscape, touch, KEY1, battery level | on the board |
| Wi-Fi scan | `scanap`, and from the interface |
| Bluetooth LE scan | `blescan -adv`, `blescan -s` |
| Web interface | from a phone |
| LoRa send and receive (EU868, MediumFast) | with a second Meshtastic node |
| Meshtastic phone app over Bluetooth | from a phone |

## Tested on 2026-12-23

| Feature | How |
|---|---|
| Touch accuracy over the whole screen, long-run stability | on the board |
| Wi-Fi + BLE + LoRa load for 5.5 minutes | no restarts; minimum free heap 34036 bytes |
| Final build (both patches) | boot, console, Wi-Fi and BLE scan, LoRa on |

## Release image, written to an erased area (2026-12-23)

| Feature | How |
|---|---|
| Display, touch, KEY1 | on the board |
| Wi-Fi and BLE scan | serial console |
| LoRa message sent after `lora set txen 1` | received by a second Meshtastic node |

## Third patch (2026-12-23)

| Feature | How |
|---|---|
| Web interface terminal shows command output with the Terminal screen closed | from a phone |

## Updated build (2026-12-23)

| Feature | How |
|---|---|
| `lora on`, then two `lora off` / `lora on` cycles | serial console, radio ok every time |
| One message sent after each start | all received by a second Meshtastic node |

Not checked on this build: receiving after a restart, the LNA write failure
path, display and touch.

## Not tested

- Other ESP32-C6 boards: `default.esp32c6` and `ghostboard` were built, not run.
