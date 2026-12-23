# GhostESP for Arduino Nesso N1

Unofficial board-support port of [GhostESP](https://github.com/GhostESP-Revival/GhostESP) to the Arduino Nesso N1 (ESP32-C6).

This is a community project. It is not affiliated with or endorsed by GhostESP-Revival, Arduino or Espressif.

## What it does

- ST7789 240x135 display in landscape, FT6336 capacitive touch;
- KEY1 as Select, battery level;
- Wi-Fi and Bluetooth LE scanning, web interface;
- SX1262 LoRa (EU868 by default), including the Meshtastic phone app over Bluetooth.

The port is based on the GhostESP `Development-deki` branch at commit `0e5d8920f` and is delivered as three patches in `patches/`. What was tested, and how, is in [docs/tested-features.md](docs/tested-features.md).

## Requirements

- An Arduino Nesso N1 and a USB cable;
- the LoRa antenna fitted before LoRa is turned on;
- [esptool](https://github.com/espressif/esptool) 5 or later, to write the firmware;
- to build from source: Linux, `git`, Python 3 and ESP-IDF v6.1.

## Installation

### Prebuilt firmware

1. Back up the current firmware (16 MB), so you can return to it:

   ```sh
   esptool -p /dev/ttyACM0 read-flash 0 0x1000000 nesso-backup.bin
   ```

2. Download `Ghost_ESP_IDF_FULL.bin` and `SHA256SUMS` from the Releases page and check the file:

   ```sh
   sha256sum -c --ignore-missing SHA256SUMS
   ```

3. Write it at address 0. This erases the settings saved on the board.

   ```sh
   esptool --chip esp32c6 -p /dev/ttyACM0 write-flash 0x0 Ghost_ESP_IDF_FULL.bin
   ```

To restore the backup: `esptool -p /dev/ttyACM0 write-flash 0 nesso-backup.bin`. See [docs/flashing.md](docs/flashing.md).

### Build from source

```sh
git clone -b v6.1 --depth 1 --recursive https://github.com/espressif/esp-idf.git ~/esp-idf
~/esp-idf/install.sh esp32c6

git clone https://github.com/chinderdelis/ghostesp-arduino-nesso-n1.git
cd ghostesp-arduino-nesso-n1
./scripts/bootstrap.sh   # clone GhostESP at the locked commit and apply the patches
./scripts/build.sh       # binaries in dist/
./scripts/flash.sh       # write dist/Ghost_ESP_IDF_FULL.bin
```

`IDF_PATH` (default `~/esp-idf`) and `PORT` (default `/dev/ttyACM0`) can be overridden.

## Usage

- Navigate with the touch screen; KEY1 is Select. KEY2 is the hardware power key and switches the board off.
- The screen turns off after about 40 seconds of inactivity.
- Web interface: join the access point `GhostNet` (password `GhostNet`) and open <http://192.168.4.1>.
- Serial console on the USB port at 115200 baud; `help` lists the commands.
- LoRa, from the console, with the radio off when changing region or preset:

  ```text
  lora set txen 1          (needed once on a freshly written board)
  lora set region eu868
  lora set preset 4        (MediumFast; the default is LongFast)
  lora on
  lora status
  lora send <text>
  lora messages
  ```

Use a region and settings that are legal where you are, and scan or test only networks you are authorised to.

## Known issues

- Free memory is low (no PSRAM), especially with the radio and Bluetooth both active.
- The backlight is on or off only.
- The on-screen keyboard is very small.
- There is no SD card slot; the LED, infrared and buzzer are not configured.
- On a freshly written board LoRa transmission is off until you run `lora set txen 1`.

Details in [docs/known-issues.md](docs/known-issues.md).

## License

GPL-3.0, the same as GhostESP. See `LICENSE` and `NOTICE.md`.

## Credits

- [GhostESP](https://github.com/GhostESP-Revival/GhostESP) by the GhostESP-Revival team and contributors.

---

## Italiano

Porting non ufficiale di GhostESP per la scheda Arduino Nesso N1 (ESP32-C6): schermo ST7789 240x135 con tocco, KEY1, batteria, scansione WiFi e Bluetooth, pagina web e LoRa SX1262 (regione predefinita EU868).

Prima di scrivere il firmware conviene salvare quello presente con `read-flash` (comando sopra). L'immagine `Ghost_ESP_IDF_FULL.bin` si scrive all'indirizzo 0 e cancella le impostazioni salvate. Montare l'antenna prima di accendere LoRa; su una scheda appena scritta serve `lora set txen 1`. KEY2 è il tasto di accensione e spegnimento. Licenza GPL-3.0.
