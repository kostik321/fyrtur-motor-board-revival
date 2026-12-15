# Placement review notes

## Verified working with J4 and E1 unpopulated

Our boards were assembled and confirmed fully functional with two parts left
**unpopulated** because JLCPCB did not stock them: `J4` (motor connector) and `E1`
(47 µF / 16 V electrolytic). **You must hand-solder these two parts yourself** after
receiving the boards — order them separately. `R1` is NOT in this list — it should be
populated by the assembler.

## Cost warning: extended / out-of-stock parts

Several components in `fyrtur-rev3-jlcpcb-bom.csv` are not stocked in JLCPCB's
standard/preferred parts library (they are "extended" parts), and some were out
of stock at order time. JLCPCB charges a per-part setup fee for extended parts in
addition to the higher component price, so ordering a **fully assembled** board
raises the cost significantly. Cheapest path: order the **bare PCB** (Gerbers
only) and hand-solder the parts yourself, or self-source the special components.

## Known source gap

The public repository does not include the original EDA project or an official
pick-and-place export. `fyrtur-rev3-jlcpcb-cpl-top.csv` is reconstructed from
the Gerber SMD-mask pad centers and silkscreen labels, then normalized into
JLCPCB's common centroid CSV shape.

## Items that need human preview confirmation

- `R1` appears in `bom.txt`, but I could not match a distinct top-side two-pad
  footprint for it from the public top SMD-mask/silkscreen overlay. Keep it in
  the BOM for source-CAD review, but do not trust the draft CPL as the final
  authority for `R1`.
- `J4` is intentionally kept out of the CPL. The public Gerbers show the motor
  connector area, but without the original CAD export the exact part orientation
  and cable exit are too easy to get wrong. Confirm the selected PH 2.0 mm
  connector before adding it to an SMT order.
- `E1` and `E2` are polarized electrolytics. Confirm the positive pad and can
  diameter before assembly.
- `D1` and `D3` are switching diodes. Confirm cathode stripe direction.
- `IC8` and `IC9` are Hall sensors. Confirm their face/orientation against the
  motor magnet geometry, not only the SOT-23 pinout.
- `IC3` and `IC4` use the BOM's `IRF5851/FDC6327C` alternate note. The draft
  BOM selects stocked `FDC6327C`; confirm the electrical ratings against the
  motor load before ordering.
- `R15` is the motor-current shunt. Confirm the selected 0.2 ohm part's power
  rating and 2512 footprint in the JLC preview.

## Suggested JLCPCB flow

1. Upload `Gerber/fyrtur-rev3-gerber.zip`.
2. Use `Assembly/fyrtur-rev3-jlcpcb-bom.csv` as the BOM.
3. Use `Assembly/fyrtur-rev3-jlcpcb-cpl-top.csv` as the top-side CPL.
4. Review every highlighted rotation and footprint in the placement preview.
5. If any JLC substitution changes package, voltage rating, current rating, or
   connector orientation, update both CSV files before ordering.

## Quick consistency checks performed

- The BOM contains all designators listed in `bom.txt`.
- The CPL covers top-side SMT parts visible in the public top SMD-mask Gerber,
  excluding `IO1`, `J4`, and unresolved `R1`.
- Candidate LCSC numbers were chosen from a public JLC/LCSC catalog lookup with
  positive stock at the time of drafting.

## 15 Dec 2026: parts not placed by JLCPCB removed from the BOM file

`IO1`, `J4` and `R1` have no row in the CPL, so JLCPCB never assembled them and only
showed an error dialog on upload. They are no longer listed in
`fyrtur-rev3-jlcpcb-bom.csv`; the full part list is still in `bom-reference.txt`.
`J4` (JST PH 2P, e.g. LCSC C295747) and the `IO1` header are hand-soldered.
The footprint name of `IC2`/`IC7` in the BOM is `TSSOP-6` (JLCPCB name for SOT-363),
so the parts are selected automatically.
