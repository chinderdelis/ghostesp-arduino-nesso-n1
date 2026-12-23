# Hardware

| Part | Description |
|---|---|
| Microcontroller | ESP32-C6, 16 MB flash, no PSRAM |
| Display | ST7789, 240x135, SPI mode 0 |
| Touch | FT6336, I2C |
| Radio | SX1262 LoRa, 3.0 V TCXO, external LNA |
| I/O expanders | two PI4IOE5V6408 |
| Battery gauge | BQ27220 (read only) |
| Charger | AW32001E, set to 256 mA |

The display and the radio share one SPI bus. Display reset, backlight, keys and
the radio power lines are behind the I/O expanders.

The firmware does not write the BQ27220 configuration; it only reads voltage,
current, capacity and state of charge.
