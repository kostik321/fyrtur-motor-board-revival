# Flashing the FYRTUR motor board

How to flash the STM32F030K6T6 on the Fyrtur motor board with an **ST-Link V2** over
SWD. Distilled from real production flashing of a JLCPCB batch and from the GitHub
issues of [mjuhanne/fyrtur-motor-board](https://github.com/mjuhanne/fyrtur-motor-board).

## ✅ Our case: a fresh board from JLCPCB

**Important:** a freshly fabricated board ships **blank** (clean STM32F030K6T6, no
read-out protection). None of the BOOT0 trace-cutting / chip-unlock hacking below is
needed.

Just:

1. Solder the `IO1` header (5-pin SWD).
2. Connect ST-Link V2: `SWCLK` / `SWDIO` / `RST` / `+3.3V` / `GND`.
3. `st-flash erase`
4. Original firmware (baseline, optional — download it first, see README):
   `st-flash write original-fyrtur-fw.bin 0x8000000`
5. Or go straight to custom:
   `st-flash write custom/fyrtur-0.87-sleep-3RPM.bin 0x8000000`

Or use the helper script: `./flash_fyrtur.sh custom/fyrtur-0.87-sleep-3RPM.bin`

## Probe expectations

```bash
st-info --probe
# Expected: chipid: 0x444, dev-type: STM32F03x
```

- A clone ST-Link V2 (fake serial like `303030...01`) has **no NRST pin**, so
  `--connect-under-reset` won't work and `NRST not connected` in the log is normal —
  a plain probe still works.

## Contact-fault troubleshooting (NOT a board defect)

The probe (a fraction of a second) may pass `0x444`, but the **write holds SWD for
~2 s and fails** on a marginal contact → `WRITE_FAIL` (`DHCSR 0x0`,
`stlink_flash_loader_run failed`), or `Verification of flash failed at offset N`, or
`0x000` afterwards. The failure point varies each time = jitter, not a bug.

Fix: re-seat or add a **drop of solder on DIO·CLK·GND** (3V3 can be held by pressure).
Once the contact is solid, it flashes on the first try.

---

## ⚠️ Original IKEA board (write-protected!)

Only relevant if you ever want to flash a **factory** Fyrtur board (from a donor) —
those MCUs are read-out + write protected.

### Step 1: board prep
- Cut the trace between **pin 31 (BOOT0)** and **pin 32 (GND)** of the STM32F030K6T6.
- Multimeter: confirm pin 31 ↔ pin 32 are no longer shorted.
- Solder a wire: pin 31 (BOOT0) → +3.3V (test point on the bottom of the board).

### Step 2: unlock the chip (via openocd)
```bash
openocd -f interface/stlink-v2.cfg -f target/stm32f0x.cfg \
  -c "init" -c "halt" -c "stm32f1x unlock 0" -c "reset halt" -c "exit"
```
After unlock: **disconnect power for ~30 s**, then reconnect.

### Step 3: flash firmware
1. Erase: `st-flash erase`
2. Write: `st-flash write <firmware>.bin 0x8000000`
