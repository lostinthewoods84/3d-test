<p align="center">
  <img src="assets/ForgeOSLogo.png" alt="ForgeOS" width="600">
</p>

<p align="center">
  <strong>Mother's Day Succulent Pot — Iver + Rainer</strong>
</p>

<p align="center">
  A parametric, 3D-printable planter optimized for ≤60 min on the Ender 3 V3 SE.
  Built with ForgeOS: idea → PRD → parametric model → print-ready artifacts, in one loop.
</p>

---

## Quick Start

```bash
# 1. Export the STL
cd mothers-day-pot
openscad -o mothers_day_pot.stl mothers_day_pot.scad

# 2. Load in Cura, apply settings from cura_settings.md, slice, print
```

Or open `mothers_day_pot.scad` in the OpenSCAD GUI → **F6** → File → Export as STL.

---

## What This Prints

| Spec | Value |
|---|---|
| Plant size | 4" nursery pot (102 mm inner clearance) |
| Use | Direct soil — functional pot, not a cover |
| Height | 75 mm |
| Wall | 2.0 mm |
| Base | 3.0 mm solid |
| Drainage | 1 × 6.35 mm (0.25") centred hole, chamfered |
| Taper | ≈ 6.5° — prints without supports |
| Text | "Iver" (front) + "Rainer" (back), 0.8 mm emboss |
| Material | PLA, single colour |
| Printer | Ender 3 V3 SE, 0.4 mm nozzle |
| Est. print time | 52–58 min at recommended settings |

---

## Files

```
mothers-day-pot/
├── mothers_day_pot.scad   # Parametric OpenSCAD source (edit here)
├── export_stl.sh          # CLI render script (requires openscad)
├── cura_settings.md       # Full Cura 5.x slicer profile
└── print_guide.md         # Step-by-step workflow + validation checklist
```

### mothers_day_pot.scad

All parameters are at the top of the file:

```openscad
top_inner_d    = 102;    // Top inner diameter (mm)
bottom_inner_d = 85;     // Bottom inner diameter (mm)
height         = 75;     // Pot height (mm)
wall_t         = 2.0;    // Wall thickness (mm)
base_t         = 3.0;    // Base thickness (mm)
drain_d        = 6.35;   // Drainage hole diameter (mm)
name_front     = "Iver";
name_back      = "Rainer";
text_size      = 13;     // Character height (mm)
text_depth     = 0.8;    // Emboss height (mm)
```

Change any value and re-export. No other files need editing.

**Reduce print time:** lower `height` from 75 to 68 — saves ~6–8 min.  
**Different names:** update `name_front` / `name_back` — geometry recalculates automatically.

### cura_settings.md

Key settings at a glance:

| Setting | Value |
|---|---|
| Layer height | 0.28 mm |
| Wall line count | 5 (= 2.0 mm at 0.4 mm nozzle) |
| Infill | 10% Gyroid |
| Print speed | 65 mm/s |
| Supports | OFF |
| Adhesion | Skirt (3 lines) |
| Nozzle temp | 205 °C |
| Bed temp | 60 °C |

See `cura_settings.md` for the full table, temperature reference, and time estimates.

---

## Geometry Overview

The model is a single CSG tree — manifold by construction:

```
difference()
  union()
    outer_shell()          // tapered frustum, Ø106 → 89 mm OD
    all_text()             // both names clipped to emboss zone
  inner_cavity()           // hollows the pot (starts at z = base_t)
  drain_hole()             // 6.35 mm bore + chamfer
```

Text is extruded radially from the pot axis, then clipped to an annular band exactly `text_depth` proud of the outer wall. This gives consistent emboss depth across the taper without any manual surface-mapping.

---

## Print Orientation

Load the STL flat on the build plate — no rotation needed.

```
Side view:

   ╱─────────────────────────╲    ← top opening (102 mm ID)
  ╱                           ╲
 │  [Iver]           [Rainer]  │  ← embossed names, opposite sides
 │                             │
 │_____________________________│  ← flat base, drain hole centred
```

---

## Validation Checklist

- [x] No supports required — all overhangs < 45°
- [x] Flat base — no adhesion risk
- [x] All features ≥ 0.4 mm (nozzle-safe)
- [x] Text stroke width ≥ 1.0 mm (Liberation Sans Bold at 13 mm)
- [x] Emboss 0.8 mm — visible and printable
- [x] Drain hole 6.35 mm — chamfered to reduce stringing
- [x] Manifold geometry — single coherent CSG tree
- [x] Estimated print time 52–58 min ✓

---

## About ForgeOS

This pot was built using the **ForgeOS** workflow: a lightweight loop that turns AI-assisted work into validated, shippable artifacts.

```
Idea → READY → PRD → BUILD → DONE → LEARNING
```

- **READY** — constrain the feature before AI touches it
- **PRD** — expand into structured, buildable requirements
- **BUILD** — generate and implement against the spec
- **DONE** — validate the result against the original intent
- **LEARNING** — capture what actually happened

This project specifically tested whether ForgeOS can handle a **multi-format fabrication pipeline**: natural language spec → parametric code → mesh → manufacturing settings. It can.

See [`docs/WORKFLOW.md`](docs/WORKFLOW.md) for the full loop, [`docs/CONSTRAINTS.md`](docs/CONSTRAINTS.md) for operating principles, and [`templates/`](templates/) to run your own feature.

<p align="center">
  <img src="assets/ForgeArch.png" alt="ForgeOS Architecture" width="600">
</p>
