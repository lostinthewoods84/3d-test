# Cura Slicer Settings — Mother's Day Succulent Pot

**Printer:** Creality Ender 3 V3 SE  
**Nozzle:** 0.4 mm  
**Material:** PLA

---

## Profile Settings

| Setting | Value | Notes |
|---|---|---|
| Layer Height | 0.28 mm | Fast but visible layers; acceptable for a pot |
| Initial Layer Height | 0.30 mm | Improves bed adhesion |
| Wall Line Count | 5 | 5 × 0.4 mm = 2.0 mm matches model wall |
| Wall Line Width | 0.4 mm | Standard for 0.4 mm nozzle |
| Top/Bottom Layers | 4 | Provides watertight base |
| Top/Bottom Thickness | 1.12 mm | = 4 × 0.28 mm |
| Infill Density | 10 % | Gyroid or grid; supports drainage slit |
| Infill Pattern | Gyroid | Slightly stronger than grid at low % |
| Print Speed | 65 mm/s | Balanced; drop to 50 mm/s if text blurs |
| Initial Layer Speed | 25 mm/s | Ensures first layer sticks |
| Travel Speed | 150 mm/s | |
| Print Temperature | 205 °C | PLA baseline; adjust ±5 °C for your brand |
| Bed Temperature | 60 °C | Standard PLA |
| Cooling Fan | 100 % | After layer 3 |
| Supports | OFF | No overhangs > 45° |
| Build Plate Adhesion | Skirt (3 lines) | Pot base is flat — no brim needed |
| Z Seam Alignment | Sharpest Corner | Hides seam in the wall taper |

---

## Wall Count Note

The model wall is **2.0 mm** thick. With a 0.4 mm nozzle:

- **5 wall lines** (`Wall Line Count = 5`) fills the wall completely — recommended for a functional water-holding pot.
- **2 wall lines** is faster (~5 min saved) but leaves 1.2 mm filled only with 10% infill; adequate for a lightweight display pot but weaker at the rim.

Choose 5 lines for a pot that will be watered regularly.

---

## Estimated Print Time

| Config | Est. Time |
|---|---|
| 5 walls, 0.28 mm layers, 10% infill | **52–58 min** |
| 2 walls, 0.28 mm layers, 10% infill | **43–48 min** |

> If Cura reports > 60 min with 5 walls, reduce **height** in `mothers_day_pot.py` from `75` to `68` mm and run `./export_step.sh`. Re-slice immediately — no other change required.

---

## Orientation in Cura

- Load **flat on base** (Z = 0 on the pot bottom). No rotation needed.
- The drain hole faces down — Cura renders it as a ~6 mm hole in the centre of the first layer.
- The text appears on the curved side walls in the 3-D preview.

---

## Temperatures (Material Reference)

| PLA Brand | Nozzle | Bed |
|---|---|---|
| Generic / Creality PLA | 200–210 °C | 60 °C |
| Hatchbox PLA | 200–210 °C | 60 °C |
| eSUN PLA+ | 205–215 °C | 65 °C |
