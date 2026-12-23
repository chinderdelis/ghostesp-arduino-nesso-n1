# Known issues

- **Low memory.** The board has no PSRAM. With LoRa started while Bluetooth is
  active the console warns about less than 45 KB of free memory and falls back to
  internal stack for the receive task; the radio still starts.
- **Console warnings** `SPI bus already initialized` and `GPIO 23 is conflict`
  appear when LoRa starts, because the display and radio share the bus.
- **LoRa transmission off after a fresh write.** With erased settings `lora on`
  answers `tx disabled`. Run `lora set txen 1` once. The command takes a number:
  writing `on` disables transmission. Both come from upstream code.
- **Backlight** is on or off only.
- **On-screen keyboard** is very small.
- **No back key.** KEY2 is the hardware power key.
- **Not present or not configured:** SD card slot (none), LED, infrared, buzzer.
- **No over-the-air updates** for this board.
