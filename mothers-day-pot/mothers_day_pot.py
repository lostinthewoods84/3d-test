"""
============================================================
 Mother's Day Succulent Pot — CadQuery (Python) source
 Names: Iver (front) + Rainer (back)
 Printer : Ender 3 V3 SE
 Material: PLA, single colour
 Target  : <=60 min print time

 Source of truth — edit parameters here, then export STEP.
 Run:
     python3 mothers_day_pot.py

 This produces:
     mothers_day_pot.step   (universal CAD format — Fusion,
                             SolidWorks, FreeCAD, Onshape, etc.)
     mothers_day_pot.stl    (mesh — drop straight into a slicer)

 The OpenSCAD source (mothers_day_pot.scad) is preserved for
 reference; CadQuery is now the source of truth because it
 produces a real BREP STEP file rather than only a triangle mesh.
============================================================
"""

import os
import sys

import cadquery as cq

# ============================================================
#  [Pot Geometry]
# ============================================================
top_inner_d    = 102.0   # Top inner diameter  (mm) — 4.02" clearance
bottom_inner_d = 85.0    # Bottom inner diameter (mm)
height         = 75.0    # Overall pot height  (mm)
wall_t         = 2.0     # Wall thickness      (mm)
base_t         = 3.0     # Base thickness      (mm)

# ============================================================
#  [Drainage]
# ============================================================
drain_d       = 6.35     # Hole diameter (mm) — 0.25"
drain_chamfer = 0.5      # Top-face chamfer (mm)

# ============================================================
#  [Embossed Text]
# ============================================================
name_front = "Iver"      # Faces +Y
name_back  = "Rainer"    # Faces -Y
text_size  = 13.0        # Character height (mm)
text_depth = 0.8         # Emboss height (mm)
font_name  = "Liberation Sans"
font_kind  = "bold"      # CadQuery: "regular" | "bold" | "italic"

# ============================================================
#  DERIVED — do not edit
# ============================================================
top_inner_r    = top_inner_d    / 2
bottom_inner_r = bottom_inner_d / 2
top_outer_r    = top_inner_r    + wall_t
bottom_outer_r = bottom_inner_r + wall_t
mid_z          = height / 2

EPS = 0.01


# ============================================================
#  Geometry primitives
# ============================================================
def outer_shell():
    """Tapered solid frustum forming the pot's outer wall."""
    return cq.Solid.makeCone(bottom_outer_r, top_outer_r, height)


def inner_cavity():
    """Cone cut out of the shell to hollow the pot. Sits on the base."""
    return cq.Solid.makeCone(
        bottom_inner_r, top_inner_r, height - base_t + EPS
    ).moved(cq.Location(cq.Vector(0, 0, base_t)))


def drain_hole():
    """Through-bore + top-face chamfer, returned as a single solid."""
    through = cq.Solid.makeCylinder(drain_d / 2, base_t + 2 * EPS).moved(
        cq.Location(cq.Vector(0, 0, -EPS))
    )
    chamfer = cq.Solid.makeCone(
        drain_d / 2, drain_d / 2 + drain_chamfer, drain_chamfer + EPS
    ).moved(cq.Location(cq.Vector(0, 0, base_t - drain_chamfer)))
    return through.fuse(chamfer)


# ============================================================
#  Embossed text
#
#  Strategy mirrors the OpenSCAD source: extrude the glyphs
#  radially outward from the pot axis, then intersect with a
#  thin frustum shell so the emboss depth is measured normal
#  to the tapered wall.
# ============================================================
def text_radial(name, theta_deg):
    """Return text extruded outward at angle theta_deg around Z."""
    extrude_len = top_outer_r + text_depth + 10.0  # well past the wall

    wp = (
        cq.Workplane("XY")
        .text(
            name,
            fontsize=text_size,
            distance=extrude_len,
            font=font_name,
            kind=font_kind,
            halign="center",
            valign="center",
            combine=False,
        )
        # Flip Y so glyphs read upright after the -90 deg X rotation below.
        .mirror("XZ")
        # Map +Z extrusion -> +Y (radially outward from the front face).
        .rotate((0, 0, 0), (1, 0, 0), -90)
        # Centre vertically on the pot wall.
        .translate((0, 0, mid_z))
    )
    if theta_deg:
        wp = wp.rotate((0, 0, 0), (0, 0, 1), theta_deg)
    return wp.val()


def all_text():
    """Both names, clipped to the emboss zone proud of the outer shell."""
    clip = cq.Solid.makeCone(
        bottom_outer_r + text_depth, top_outer_r + text_depth, height
    )
    combined = text_radial(name_front, 0).fuse(text_radial(name_back, 180))
    return combined.intersect(clip)


# ============================================================
#  Assemble
# ============================================================
def build_pot():
    return (
        outer_shell()
        .fuse(all_text())
        .cut(inner_cavity())
        .cut(drain_hole())
    )


# ============================================================
#  Export
# ============================================================
def main():
    out_dir = os.path.dirname(os.path.abspath(__file__))
    pot = build_pot()

    step_path = os.path.join(out_dir, "mothers_day_pot.step")
    stl_path  = os.path.join(out_dir, "mothers_day_pot.stl")

    cq.exporters.export(pot, step_path, exportType="STEP")
    cq.exporters.export(
        pot, stl_path, exportType="STL", tolerance=0.05, angularTolerance=0.2
    )

    print(f"Wrote {step_path}")
    print(f"Wrote {stl_path}")


if __name__ == "__main__":
    sys.exit(main())
