# Pinout

| Function | Pin |
|---|---|
| I2C SDA / SCL | GPIO10 / GPIO8 |
| Shared SPI SCK / MOSI / MISO | GPIO20 / GPIO21 / GPIO22 |
| Display CS / DC | GPIO17 / GPIO16 |
| LoRa NSS / DIO1 / BUSY | GPIO23 / GPIO15 / GPIO19 |

| I2C device | Address |
|---|---|
| FT6336 touch | 0x38 |
| Expander 0 | 0x43 |
| Expander 1 | 0x44 |
| AW32001E charger | 0x49 |
| BQ27220 gauge | 0x55 |

| Expander line | Function |
|---|---|
| 0x43 bit 0 / bit 1 | KEY1 / KEY2 |
| 0x43 bit 5 / 6 / 7 | LoRa LNA / antenna switch / LoRa power |
| 0x44 bit 0 / 1 / 2 | power off / display reset / Grove power |
| 0x44 bit 6 / 7 | backlight / LED |
