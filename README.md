# FYRTUR Shtora — IKEA Fyrtur motor board replacement & flashing

A ready-to-use bundle to **order a new motor control board** for IKEA **Fyrtur** /
**Kadrilj** roller blinds and **flash** it. The weak point of these blinds is not
the motor or the mechanics — it's the motor control PCB, which tends to fail over
time. This repo lets you revive the blind instead of throwing it away.

> ⚠️ This project is **not affiliated with IKEA**. It is a hobby repair project.
> All attribution is in [CREDITS.md](CREDITS.md). Licenses are in [licenses/](licenses/).

## ⚠️ Battery drain: BOM corrected (15 Dec 2026), long-term test still running

Boards built from the **original** order files of this repository work, but drain the
battery much faster than an original IKEA board: about **8–10 % per day**, versus roughly
0.2 % per day on a healthy blind.

- **Suspected cause:** the parts at `IC7` and `IC2` in the old BOM (before 15 Dec 2026)
  were plain transistor pairs without built-in base resistors.
- **Fix:** `IC7` → `PUMD3` (LCSC C193527), `IC2` → `PUMH11` (LCSC C135827). Same SOT-363
  footprint, pin-for-pin. In the placement file `IC2` is now 180° instead of 90° (the JLCPCB
  library footprint of PUMH11 is turned 90° relative to the old part); `IC7` is unchanged.
  Both were checked in the JLCPCB placement preview on 15 Dec 2026.
- **The BOM in `order/` now contains the new parts** (changed on 15 Dec 2026).
- **Test status (interim, 16 Dec 2026):** both parts were replaced on one installed blind on
  12 Dec 2026. Four days later it is still at 8.3 V / 99 %, with no sign of the old fast
  drain (at 8–10 % per day it would have lost roughly a third of the battery by now).
  The blind works normally and is in everyday use.

  | Date | Reworked blind | Reference blind (healthy) |
  |---|---|---|
  | 13 Dec | 8.3 V / 100 % | 7.2 V / 54 % |
  | 14 Dec | 8.3 V / 99 % | 7.2 V / 54 % |
  | 15 Dec | 8.3 V / 99 % | 7.2 V / 54 % |
  | 16 Dec | 8.3 V / 99 % | 7.2 V / 54 % |

  **Not a final result yet:** this is one blind, voltage is reported only in 0.1 V steps,
  and a freshly charged battery can stay near 100 % for a few days. The next check is
  planned for 19–20 Dec; the result will be posted here and in the issue below.
- **If you already have boards built from the old BOM:** replace `IC7` and `IC2` by hand
  with the parts above.
- A board assembled by JLCPCB directly from the new BOM has **not been ordered or tested
  yet** — only the hand-reworked board has. Order at your own risk until the test is done.

Note: the schematic PDF in `order/` is the unmodified upstream drawing and still shows the
old part names at `IC2` and `IC7` — the BOM is what counts.

Discussion and measurements:
[daanvdl/fyrtur-motor-board-pcb issue #6](https://github.com/daanvdl/fyrtur-motor-board-pcb/issues/6).

## Status: boards work (2 parts unpopulated: J4, E1), battery-drain fix under test

The boards arrived **fully assembled** (JLCPCB PCBA) and have been **tested in real
hardware** — flashed, installed, and confirmed **fully functional**, even with **two
components left unpopulated**: **`J4`** (motor connector) and **`E1`** (47 µF / 16 V
electrolytic) — parts that JLCPCB did not have in stock. **You must hand-solder these
two parts yourself** after receiving the boards. This is not a theoretical design:
the order files in this repository produced working, drop-in replacement motor boards.

---

## What's inside

```
fyrtur-shtora/
├── order/                              ← files to order boards from JLCPCB
│   ├── fyrtur-rev3-gerber.zip          ← Gerbers (daanvdl, rev3) — upload to JLCPCB
│   ├── ikea-fyrtur-motor-board_DAAN.pdf← schematic (daanvdl)
│   ├── bom-reference.txt               ← original value-only BOM (daanvdl)
│   ├── fyrtur-rev3-jlcpcb-bom.csv      ← our PCBA BOM (designators + LCSC #)
│   ├── fyrtur-rev3-jlcpcb-cpl-top.csv  ← our CPL (centroid/rotation, top side)
│   └── placement-review-notes.md       ← MUST-check items before ordering
├── firmware/
│   ├── custom/                         ← mjuhanne custom firmware (MIT, "silent" mode)
│   ├── FLASHING-GUIDE.md               ← how to flash (ST-Link V2 + SWD)
│   └── flash_fyrtur.sh                 ← probe→erase→write→readback-md5 script
├── licenses/                           ← original license/notice texts of each author
└── CREDITS.md                          ← all repositories of the board & firmware authors
```

---

## 1. Ordering the boards at JLCPCB

Verified on JLCPCB (batch of 30, 2026). Flow:

1. **PCB:** upload `order/fyrtur-rev3-gerber.zip`.
   - Thickness **1.6 mm**, finish **HASL** (sufficient) or **ENIG** (better heat
     tolerance for hand soldering).
2. **PCBA (optional, assembly):**
   - BOM → `order/fyrtur-rev3-jlcpcb-bom.csv`
   - CPL → `order/fyrtur-rev3-jlcpcb-cpl-top.csv`
3. **Verify every item** from
   [`order/placement-review-notes.md`](order/placement-review-notes.md) in the
   JLCPCB placement preview — polarity of `D1/D2/D3/E1/E2`, rotations of
   `IC1…IC10`, Hall sensors `IC8/IC9`, current shunt `R15`, motor connector `J4`.

> ⚠️ **Important BOM correction:** `D1/D3` are **SOD-323** (`1N4148WS`, LCSC `C2128`),
> **not** SOD-123. SOD-123 physically does not fit the land pattern (2.31 mm pad
> pitch measured from the Gerbers). This is already fixed in our `*-bom.csv`.

> ℹ️ **The CPL/BOM are reconstructed** from daanvdl's public Gerbers (the original
> EDA pick-and-place export is not in the source). So the JLCPCB placement preview
> is mandatory. `IO1`, `J4` and `R1` are not in the JLCPCB files: `IO1` and `J4` are
> hand-soldered, `R1` is not populated (see notes).

> 💰 **Cost note — assembled (PCBA) vs bare PCB.** Several components in this BOM are
> **not** in JLCPCB's standard/preferred parts library (they are "extended" parts) or
> were **out of stock** at order time. Having JLCPCB assemble those parts adds a
> per-part **setup fee** on top of a higher component price, so a **fully assembled**
> board gets **significantly more expensive**. If you want to keep the cost down,
> order the **bare PCB (Gerbers only)** and either hand-solder the parts yourself or
> source the special components separately. Pick full PCBA only if the price for the
> extended parts is acceptable to you.

---

## 2. Flashing

A fresh JLCPCB board comes **blank** (clean STM32F030K6T6, no read-out protection)
— no BOOT0 "hacking" needed. ST-Link V2 over SWD is enough. Full guide:
[`firmware/FLASHING-GUIDE.md`](firmware/FLASHING-GUIDE.md), script:
[`firmware/flash_fyrtur.sh`](firmware/flash_fyrtur.sh).

### Original (factory) IKEA firmware
Makes the board behave 1:1 like the factory one. We **do not host it here** (it is
IKEA's proprietary code) — get it from the board author's repository:

➡️ **https://github.com/daanvdl/fyrtur-motor-board-pcb/blob/main/Firmware/original-fyrtur-fw.bin**
(raw: `https://github.com/daanvdl/fyrtur-motor-board-pcb/raw/main/Firmware/original-fyrtur-fw.bin`)
— md5 `0fc775b9669094a5b2c7eb66a2a70b4b`.

### Custom firmware (silent operation, speed control)
[`firmware/custom/`](firmware/custom/) contains **mjuhanne** builds (MIT) that make
the blind nearly silent and add speed control. Recommended:
`fyrtur-0.87-sleep-3RPM.bin`. Full version history and source code live in the
author's repository: **https://github.com/mjuhanne/fyrtur-motor-board**.

---

## Licensing & authorship (short)

This is a bundle from several sources, each with its own terms — details in
[CREDITS.md](CREDITS.md):

| Part | Author | License |
|---|---|---|
| Gerbers, schematic, original firmware | [**daanvdl**](https://github.com/daanvdl/fyrtur-motor-board-pcb) | OSHW — "reuse with credit" |
| Custom firmware | [**mjuhanne**](https://github.com/mjuhanne/fyrtur-motor-board) | MIT © 2020 Marko Juhanne |
| BOM/CPL/notes, guide, script | this repo | MIT |

The original IKEA firmware is **IKEA's proprietary property**, not redistributed
here — only a link to where the board's author already published it.
