# CREDITS — none of this would exist without these people

This repository is just a **convenience bundle** around other people's work. All the
real, hard, inventive engineering — reverse-engineering the hardware and writing the
firmware from scratch — was done by the authors listed below. **Without them, none of
this would exist.** Deepest respect and gratitude to each of them. 🙏

---

## ⭐ Marko Juhanne — `mjuhanne` — firmware (the foundation of everything)

The person who **wrote the custom firmware from scratch** for the Fyrtur motor
module, reverse-engineered the protocol, and made the blinds nearly silent. His work
is what sparked the entire Fyrtur ecosystem — including the hardware redesign of the
board. **This is the original source. Everything else grew out of it.**

Profile: **https://github.com/mjuhanne**

All of the author's repositories:

| Repository | Description | Lang |
|---|---|---|
| **[fyrtur-motor-board](https://github.com/mjuhanne/fyrtur-motor-board)** ⭐ | Custom firmware for the STM32-based IKEA Fyrtur motor board (the core of this whole project) | C |
| [fyrtur-esp](https://github.com/mjuhanne/fyrtur-esp) | ESP32 / ESP8266 wireless controller for Fyrtur blinds | C |
| [ikea-fyrtur](https://github.com/mjuhanne/ikea-fyrtur) | ESP8266 WiFi module (PCB) for IKEA Fyrtur blinds | — |
| [idf-stm-flash](https://github.com/mjuhanne/idf-stm-flash) | STM32 OTA update via ESP32 (esp-idf) | C |
| [node-framework](https://github.com/mjuhanne/node-framework) | Framework for ESP32/ESP8266 nodes via MQTT + Home Assistant | C |
| [esp-wifi-manager](https://github.com/mjuhanne/esp-wifi-manager) | Captive portal for ESP32 WiFi configuration | C |
| [esp-si7021](https://github.com/mjuhanne/esp-si7021) | ESP32 component for the Si7021 sensor | C |
| [OVMS-SWCAN](https://github.com/mjuhanne/OVMS-SWCAN) | SWCAN add-on board for Open Vehicle Monitoring System | — |

Firmware license: **MIT © 2020 Marko Juhanne** — copy in
[`licenses/mjuhanne-fyrtur-motor-board-MIT.txt`](licenses/mjuhanne-fyrtur-motor-board-MIT.txt).

---

## ⭐ Daan van de Lagemaat — `daanvdl` — the hardware board (drop-in replacement)

The person who **reverse-engineered and fully recreated the Fyrtur motor board** as a
drop-in replacement: cleaned up the schematic, fixed and added missing components,
made soldering and reprogramming easier, and published ready-to-fab Gerbers plus the
original firmware. **This is exactly what makes it possible for us to order a new
board at all.**

Profile: **https://github.com/daanvdl**

Key repository for us:

| Repository | Description |
|---|---|
| **[fyrtur-motor-board-pcb](https://github.com/daanvdl/fyrtur-motor-board-pcb)** ⭐ | IKEA Fyrtur Motorboard Replacement (Drop-In Replica) — Gerbers, schematic, original firmware |

Other repositories by the author (mostly retro-Macintosh hardware — a true craftsman):

| Repository | Description | Lang |
|---|---|---|
| [macintosh-se-analog-board](https://github.com/daanvdl/macintosh-se-analog-board) | Recreation of the Macintosh SE(/30) analog board (630-0147-C) | — |
| [macintosh_se30_tactile_support](https://github.com/daanvdl/macintosh_se30_tactile_support) | For S1/S2 on the Macintosh SE/30 logic board | — |
| [Macintosh-Analogboard](https://github.com/daanvdl/Macintosh-Analogboard) | Macintosh 128K/512K/Plus analog board recreation (820-0107-D) | — |
| [Classic-Analogboard-Late](https://github.com/daanvdl/Classic-Analogboard-Late) | Macintosh Classic II analog board recreation (820-0525-A) | — |
| [Classic-Analogboard-Early](https://github.com/daanvdl/Classic-Analogboard-Early) | Macintosh Classic I/II analog board recreation (820-0395-A / 630-0420) | — |
| [macintosh-portable-cr76e-powerboard](https://github.com/daanvdl/macintosh-portable-cr76e-powerboard) | 1:1 drop-in replacement for the Sony CR-76E power board | — |
| [mac128k-pal-replacements](https://github.com/daanvdl/mac128k-pal-replacements) | Replacing PAL/PLA logic with modern 16V8 devices | — |
| [sprintlayout6-to-jlcpcb](https://github.com/daanvdl/sprintlayout6-to-jlcpcb) | PowerShell converter Sprint-Layout 6 → JLCPCB | PowerShell |
| [macintosh-compact-vga-atx](https://github.com/daanvdl/macintosh-compact-vga-atx) | ATX-powered VGA test board for Macintosh logic boards (RPi Pico) | — |
| [radeon-7000-pci-mac-rom](https://github.com/daanvdl/radeon-7000-pci-mac-rom) | 128KB Mac ROM enabling ATI Radeon 7000 PCI in Classic Mac OS | — |
| [Weenect-XS-cat-dock](https://github.com/daanvdl/Weenect-XS-cat-dock) | 3D-printable charging docks for the Weenect XS Cat GPS tracker | — |
| [mac_plus_sw1](https://github.com/daanvdl/mac_plus_sw1) | Drop-in replacement for the Macintosh power switch (SW1) | — |
| [ColorClassicFAN](https://github.com/daanvdl/ColorClassicFAN) | Macintosh Color Classic fan housing (805-0222) | — |
| [ColorClassicButtonboard](https://github.com/daanvdl/ColorClassicButtonboard) | Macintosh Color Classic button board | — |
| [ColorClassicFLoppySled](https://github.com/daanvdl/ColorClassicFLoppySled) | Macintosh Color Classic floppy drive housing | — |
| [Brauer-SP-QU60RH-Clock-Module](https://github.com/daanvdl/Brauer-SP-QU60RH-Clock-Module) | Drop-in clock module with WiFi/NTP/DST | C++ |
| [M4099LL-B](https://github.com/daanvdl/M4099LL-B) | Recreation of the Apple Macintosh external video connector M4099LL/B | — |

Board license: in the README the author states *"Open-source hardware. You are free to
reuse, modify, and improve — please credit the original authors and references."* —
full notice in
[`licenses/daanvdl-fyrtur-motor-board-pcb-NOTICE.md`](licenses/daanvdl-fyrtur-motor-board-pcb-NOTICE.md).

---

## 🙏 Special thanks

- **Gregor Riesinger** — the article
  ["Silencing Fyrtur blinds with custom firmware"](https://riesinger.dev/posts/silencing-fyrtur-blinds-with-custom-firmware/),
  which first showed in detail how to apply mjuhanne's firmware and inspired daanvdl's
  hardware redesign.

---

## What in this repo is ours

Our contribution is small and supporting (MIT-licensed): the reconstructed JLCPCB
PCBA pack (`order/*-bom.csv`, `order/*-cpl-top.csv`, `order/placement-review-notes.md`),
the flashing guide (`firmware/FLASHING-GUIDE.md`), and the harness script
(`firmware/flash_fyrtur.sh`). All of it is **derived from the public sources above**
and would make no sense without them.
