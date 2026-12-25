# GhostESP for Arduino Nesso N1

Unofficial board-support port of [GhostESP](https://github.com/GhostESP-Revival/GhostESP) to the Arduino Nesso N1 (ESP32-C6, ST7789 touch display, SX1262 LoRa).

GhostESP is developed by the GhostESP-Revival team and contributors. All of the firmware's features are their work; this repository only adds what is needed to run it on one more board. It is a community project and is not affiliated with or endorsed by GhostESP-Revival, Arduino or Espressif.

- Upstream project: <https://github.com/GhostESP-Revival/GhostESP>
- Website: <https://ghostesp.net>
- Documentation: <https://docs.ghostesp.net>
- Community: <https://discord.gg/5cyNmUMgwh>
- Pull request for this board: [GhostESP-Revival/GhostESP#462](https://github.com/GhostESP-Revival/GhostESP/pull/462)

<p align="center">
  <img src="docs/images/portal-dashboard.png" alt="Web interface dashboard" width="460">
  <img src="docs/images/portal-phone.png" alt="Web interface terminal on a phone-sized screen" width="144">
</p>
<p align="center"><sub>Preview of the GhostESP web interface, rendered on a computer without a board connected. The terminal text comes from a Nesso N1 serial console.</sub></p>

## Contents

- [Status](#status)
- [What works on this board](#what-works-on-this-board)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [How the port works](#how-the-port-works)
- [Repository layout](#repository-layout)
- [Troubleshooting](#troubleshooting)
- [Known issues](#known-issues)
- [License](#license)
- [Credits](#credits)

## Status

| | |
|---|---|
| Upstream base | `Development-deki` at commit `bb2d5ab35` (after `v2.2.3-pre4`) |
| Toolchain | ESP-IDF v6.1 |
| Release | `v2.2.3-pre4+nesso.2` |
| Patches | 4, in `patches/` |
| Application size | about 4.2 MB of a 6 MB application partition |
| Free heap after boot | about 42 KB (no PSRAM on this board) |
| Hardware tested on | one Arduino Nesso N1 |

## What works on this board

| Feature | State | How it was checked |
|---|---|---|
| Display, 240x135 landscape | tested | on the board |
| Capacitive touch | tested | on the board, whole screen |
| KEY1 as Select | tested | on the board |
| Battery level | tested | on the board |
| Wi-Fi scan | tested | serial console and interface |
| Bluetooth LE scan | tested | serial console |
| Web interface | tested | from a phone |
| Web interface terminal output | tested, fix merged upstream in #461 | from a phone |
| LoRa send and receive (EU868, MediumFast) | tested | with a second Meshtastic node |
| LoRa off and on again | tested | two cycles, one message sent after each start |
| Meshtastic phone app over Bluetooth | tested | from a phone |
| Wi-Fi + BLE + LoRa together | tested | 5.5 minutes, no restarts |

The rest of GhostESP's features are built from upstream as they are and were not tested one by one on this board. Details and dates are in [docs/tested-features.md](docs/tested-features.md).

Not available: SD card (the board has no slot). Not configured: LED, infrared, buzzer, over-the-air updates.

## Requirements

- An Arduino Nesso N1 and a USB cable;
- the LoRa antenna fitted before LoRa is turned on;
- [esptool](https://github.com/espressif/esptool) 5 or later (`pip install esptool`) to write the firmware;
- to build from source: Linux, `git`, Python 3 and ESP-IDF v6.1.

The board appears as `/dev/ttyACM0` on Linux. Check with `ls -l /dev/serial/by-id`.

## Installation

### 1. Back up the current firmware

This reads the whole 16 MB flash, so you can put the board back exactly as it was.

```sh
esptool -p /dev/ttyACM0 read-flash 0 0x1000000 nesso-backup.bin
esptool -p /dev/ttyACM0 verify-flash 0 nesso-backup.bin
```

A backup can contain saved passwords. Do not share it.

### 2a. Write the prebuilt firmware

Download `Ghost_ESP_IDF_FULL.bin` and `SHA256SUMS` from the [Releases page](https://github.com/chinderdelis/ghostesp-arduino-nesso-n1/releases), then:

```sh
sha256sum -c --ignore-missing SHA256SUMS
esptool --chip esp32c6 -p /dev/ttyACM0 write-flash 0x0 Ghost_ESP_IDF_FULL.bin
```

Writing the full image erases the settings saved on the board. The separate images and their addresses are listed in [docs/flashing.md](docs/flashing.md).

### 2b. Or build from source

```sh
git clone -b v6.1 --depth 1 --recursive https://github.com/espressif/esp-idf.git ~/esp-idf
~/esp-idf/install.sh esp32c6

git clone https://github.com/chinderdelis/ghostesp-arduino-nesso-n1.git
cd ghostesp-arduino-nesso-n1
./scripts/bootstrap.sh   # clone GhostESP at the locked commit and apply the patches
./scripts/build.sh       # binaries and SHA256SUMS in dist/
./scripts/flash.sh       # write dist/Ghost_ESP_IDF_FULL.bin
```

`flash.sh` needs `esptool` in your `PATH`. `IDF_PATH` (default `~/esp-idf`) and `PORT` (default `/dev/ttyACM0`) can be overridden.

### Going back to the previous firmware

```sh
esptool -p /dev/ttyACM0 write-flash 0 nesso-backup.bin
esptool -p /dev/ttyACM0 verify-flash 0 nesso-backup.bin
```

## Usage

### First start

On a freshly written board GhostESP opens its setup wizard. It can be completed on the touch screen or skipped. The on-screen keyboard is small; the web interface and the serial console are easier for typing.

### On the board

- Navigate with the touch screen; KEY1 is Select.
- KEY2 is the hardware power key and switches the board off. There is no back key.
- The screen turns off after about 40 seconds of inactivity.

### Web interface

1. Join the access point `GhostNet` (default password `GhostNet`; change it if others are nearby).
2. Open <http://192.168.4.1>.
3. Commands typed in the web terminal run on the board and their output is shown in the same page.

### Serial console

Connect to the USB port at 115200 baud. `help` lists the commands. Commands used while testing this port:

| Command | What it does |
|---|---|
| `version`, `chipinfo` | firmware version, chip and free memory |
| `scanap 8` | Wi-Fi scan for 8 seconds |
| `blescan -adv`, `blescan -s` | start and stop a Bluetooth LE advertiser scan |
| `lora help` | list the LoRa commands |

### LoRa

Fit the antenna first. Change region or preset only while the radio is off.

```text
lora set txen 1          (needed once on a freshly written board)
lora set region eu868
lora set preset 4        (MediumFast; the default is LongFast)
lora on
lora status
lora send <text>
lora messages
```

Nodes only hear each other when region and preset match.

### Responsible use

Use a region and settings that are legal where you are. Scan or test only networks and devices you own or are authorised to test. The disclaimers of the [upstream project](https://github.com/GhostESP-Revival/GhostESP#disclaimers) apply.

## How the port works

The radio and the display share one SPI bus, and several control lines are not on the microcontroller but behind two PI4IOE5V6408 I/O expanders on the I2C bus.

| Area | What the port does |
|---|---|
| Board bring-up | `lvgl_tft/nesso_n1.c` sets up both expanders, the AW32001E charger (256 mA), display reset, backlight and radio power. The output latch is written before the outputs are enabled, so the power-off line does not glitch. |
| Display | SPI mode 0, the "clean" ST7789 initialisation sequence and a panel offset of 40, 53 |
| SPI on ESP32-C6 | automatic DMA channel; the SX1262 driver uses SPI2 on chips with a single general-purpose SPI host |
| Radio | LDO regulator, 3.0 V TCXO (new option `LORA_TCXO_3V0`), external LNA switched off while transmitting |
| Keys | KEY1 is read from the expander and sent as Select |
| Battery gauge | BQ27220 is only read; its configuration is not written |
| SD card | probing is skipped, because there is no slot and probing detaches the display from the bus |
| LoRa restart | the SX1262 is woken from sleep, as the board has no radio reset line (patch 4, by [jaylikesbunda](https://github.com/jaylikesbunda)) |

Changes that also affect other boards are the DMA channel on ESP32-C6, the SPI host selection and the radio wake-up on boards without a reset line. They were tested on the Nesso N1 only.

Pin assignments are in [docs/pinout.md](docs/pinout.md), hardware notes in [docs/hardware.md](docs/hardware.md).

## Repository layout

```text
patches/        the port, as four patches on top of the locked upstream commit
scripts/        bootstrap.sh, apply-patches.sh, build.sh, flash.sh
docs/           hardware, pinout, flashing, tested features, known issues, images
upstream.lock   upstream repository, branch, commit, toolchain and board profile
LICENSE         GPL-3.0
NOTICE.md       origin of the code
```

`bootstrap.sh` creates `GhostESP-src/` and `build.sh` creates `dist/`; both are ignored by git.

## Troubleshooting

| Symptom | What to do |
|---|---|
| `lora on` answers `tx disabled` | run `lora set txen 1` once. The value is a number: `on` disables transmission. |
| LoRa does not start and asks for a region | run `lora set region <name>` |
| No messages between two nodes | check that region and preset are the same on both |
| `SPI bus already initialized` or `GPIO 23 is conflict` when LoRa starts | expected: display and radio share the bus |
| `gpio_num error` and `SD Card` messages at boot | expected: there is no SD card slot |
| The phone loses the web interface during a Wi-Fi scan | wait for the scan to end and join `GhostNet` again |

## Known issues

- Free memory is low, especially with the radio and Bluetooth both active.
- The backlight is on or off only.
- The on-screen keyboard is very small.

Details in [docs/known-issues.md](docs/known-issues.md). Please report problems with this board in this repository's issues, not to the upstream project.

## License

GPL-3.0, the same as GhostESP. See `LICENSE` and `NOTICE.md`. The patches and the released binaries are derivative works of GhostESP.

## Credits

This port exists because of the people who wrote GhostESP:

- [GhostESP: Revival](https://github.com/GhostESP-Revival/GhostESP), maintained by [jaylikesbunda](https://github.com/jaylikesbunda) with its contributors;
- [Spooks4576](https://github.com/Spooks4576), original GhostESP developer;
- jaylikesbunda, who also fixed the LoRa restart and LNA switching of this port (patch 4);
- everyone listed in the [upstream credits](https://github.com/GhostESP-Revival/GhostESP#credits).

The LoRa support builds on the upstream work that uses [Meshtastic](https://meshtastic.org) as its reference; Meshtastic is a registered trademark of its owner. The GhostESP name is used here to describe compatibility, following the project's [brand guidelines](https://github.com/GhostESP-Revival/GhostESP/blob/Development-deki/BRAND_GUIDELINES.md).

Thank you to the authors for a firmware with a board-profile system that makes a port like this possible.

Nesso N1 port by [Antonino Albanese (chinderdelis)](https://github.com/chinderdelis).

---

## Italiano

Porting non ufficiale di [GhostESP](https://github.com/GhostESP-Revival/GhostESP) per la scheda Arduino Nesso N1 (ESP32-C6). Il firmware e le sue funzioni sono opera degli autori di GhostESP; qui c'è solo il supporto per questa scheda.

Funzionano, e sono stati provati, schermo, tocco, KEY1, batteria, scansione WiFi e Bluetooth, pagina web, LoRa SX1262 (impostare la regione prima del primo uso; provato su EU868) e app Meshtastic.

Prima di scrivere il firmware salvare quello presente con `read-flash` (comandi sopra). L'immagine `Ghost_ESP_IDF_FULL.bin` si scrive all'indirizzo 0 e cancella le impostazioni salvate. Montare l'antenna prima di accendere LoRa; su una scheda appena scritta serve `lora set txen 1`. KEY2 è il tasto di accensione e spegnimento. Licenza GPL-3.0.
