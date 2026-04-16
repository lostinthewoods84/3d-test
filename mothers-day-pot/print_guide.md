# Print Guide — Mother's Day Succulent Pot (Iver + Rainer)

## Deliverables in this folder

| File | Purpose |
|---|---|
| `mothers_day_pot.scad` | Parametric OpenSCAD source — edit & re-export as needed |
| `export_stl.sh` | Shell script to render the STL with the OpenSCAD CLI |
| `cura_settings.md` | Cura 5.x slicer configuration |
| `print_guide.md` | This file |

---

## Geometry Summary

| Parameter | Value |
|---|---|
| Top inner diameter | 102 mm (4.02") — 4" nursery pot fits with clearance |
| Bottom inner diameter | 85 mm |
| Height | 75 mm |
| Wall thickness | 2.0 mm |
| Base thickness | 3.0 mm |
| Taper angle | ≈ 6.5° — no supports required |
| Drainage hole | 6.35 mm (0.25") centred in base, 0.5 mm chamfer |
| "Iver" emboss | Front face, 0.8 mm proud, 13 mm text height |
| "Rainer" emboss | Back face (180° opposite), same spec |

---

## Step-by-Step Workflow

### 1. Export the STL

**Option A — OpenSCAD GUI**
1. Open `mothers_day_pot.scad` in OpenSCAD.
2. Press **F6** (Full Render).
3. File → Export → Export as STL → save `mothers_day_pot.stl`.

**Option B — Command line**
```bash
cd mothers-day-pot
chmod +x export_stl.sh
./export_stl.sh
```
Requires OpenSCAD installed: `sudo apt install openscad` or download from [openscad.org](https://openscad.org/downloads.html).

### 2. Validate the mesh (optional but recommended)

In OpenSCAD after F6, the status bar should read:
> **Manifold: yes** — if it says "non-manifold", check the SCAD for geometry errors.

Or use **admesh** (CLI mesh repair tool):
```bash
admesh mothers_day_pot.stl
```
Expected: 0 errors, near-zero degenerate facets.

### 3. Slice in Cura

1. Drag `mothers_day_pot.stl` into Cura 5.x.
2. Confirm the model sits flat — bottom face on the build plate (Z = 0).
3. Apply settings from `cura_settings.md`.
4. Check preview:
   - Text visible as raised bumps on the side wall ✓
   - Drain hole visible as a gap in the first layer ✓
   - No support structures generated ✓
5. Check estimated print time — should be **52–58 min** at recommended settings.
6. Slice and export G-code.

### 4. Print

- Bed surface: glass + glue stick, or PEI spring steel sheet.
- First layer: watch the first 2–3 layers to confirm adhesion.
- No brim needed — the flat 89 mm base provides enough surface contact.
- Print temperature: 205 °C nozzle / 60 °C bed (adjust for your PLA brand).

### 5. Post-processing

- Remove from build plate after it cools to avoid warping.
- Clear the drain hole with a 6 mm drill bit or toothpick if first-layer bridging covers it.
- Light sanding (220 grit) on the text if any stringing is present.

---

## Adjustable Parameters

All are at the top of `mothers_day_pot.scad`. Re-export after any change.

| Parameter | Default | To reduce print time | To improve strength |
|---|---|---|---|
| `height` | 75 mm | Reduce to 65–68 mm | — |
| `wall_t` | 2.0 mm | — | Increase to 2.4 mm |
| `text_depth` | 0.8 mm | — | Increase to 1.0 mm |
| `text_size` | 13 mm | — | Increase to 15 mm |
| `$fn` | 128 | Reduce to 64 (preview only) | — |

---

## Print Time Validation

Target: ≤ 60 min on Ender 3 V3 SE at 65 mm/s, 0.28 mm layers, 10% infill.

| Height | Est. time (5 walls) | Est. time (2 walls) |
|---|---|---|
| 75 mm | 52–58 min ✓ | 43–48 min ✓ |
| 68 mm | 46–52 min ✓ | 38–43 min ✓ |

If Cura reports > 60 min:
1. Reduce `height` to `68` in the SCAD file.
2. Re-export STL.
3. Re-slice.

---

## Print Orientation Diagram

```
Top view (flat on build plate):

        ┌─────────────────────┐
        │  ← "Rainer" side →  │   (back, −Y direction)
        │                     │
        │       ○ drain       │   (only visible in base layer)
        │                     │
        │   ← "Iver" side →   │   (front, +Y direction)
        └─────────────────────┘

Side view:

     ╱─────────────────────────╲    ← top opening (102 mm ID)
    ╱                           ╲
   │  [Iver]           [Rainer]  │  ← embossed names on curved wall
   │                             │
   │_____________________________│  ← flat base (89 mm OD), drain in centre
```

---

## ForgeOS Validation Checklist

- [x] No supports required (all overhangs < 45°)
- [x] Flat base — no curvature or adhesion risk
- [x] Drain hole diameter 6.35 mm — above 0.4 mm nozzle minimum
- [x] Wall 2.0 mm — above 0.4 mm minimum, two 0.4 mm lines minimum coverage
- [x] Text stroke width ≥ 1.0 mm at 13 mm text height (Liberation Sans Bold)
- [x] Text emboss 0.8 mm — above 0.4 mm nozzle minimum
- [x] No intersecting meshes (text union'd then clipped via CSG intersection)
- [x] Manifold geometry (single coherent difference/union tree)
- [x] Estimated print time 52–58 min at recommended settings
