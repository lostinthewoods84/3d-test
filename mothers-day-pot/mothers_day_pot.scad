// ============================================================
//  Mother's Day Succulent Pot
//  Names: Iver (front) + Rainer (back)
//  Printer : Ender 3 V3 SE
//  Material: PLA, single colour
//  Target  : ≤60 min print time
//
//  Source of truth – edit parameters here, then export STL.
//  "Export as STL" in OpenSCAD GUI, or run:
//      openscad -o mothers_day_pot.stl mothers_day_pot.scad
// ============================================================

/* [Pot Geometry] */
top_inner_d    = 102;   // Top inner diameter  (mm)  – 4.02" clearance
bottom_inner_d = 85;    // Bottom inner diameter (mm)
height         = 75;    // Overall pot height  (mm)
wall_t         = 2.0;   // Wall thickness      (mm)
base_t         = 3.0;   // Base thickness      (mm)

/* [Drainage] */
drain_d        = 6.35;  // Hole diameter (mm)  – 0.25"
drain_chamfer  = 0.5;   // Top-face chamfer    (mm)  – reduces stringing

/* [Embossed Text] */
name_front     = "Iver";    // Faces the viewer
name_back      = "Rainer";  // Opposite side
text_size      = 13;        // Character height  (mm)
text_depth     = 0.8;       // Emboss height     (mm)
font_name      = "Liberation Sans:style=Bold";

/* [Render Quality] */
$fn = 128;   // Cylinder facets — reduce to 64 for faster preview

// ============================================================
//  DERIVED (do not edit)
// ============================================================
top_inner_r    = top_inner_d    / 2;
bottom_inner_r = bottom_inner_d / 2;
top_outer_r    = top_inner_r    + wall_t;
bottom_outer_r = bottom_inner_r + wall_t;
mid_z          = height / 2;

// ============================================================
//  MODULE: outer frustum (solid tapered cylinder)
// ============================================================
module outer_shell() {
    cylinder(h=height, r1=bottom_outer_r, r2=top_outer_r, center=false);
}

// ============================================================
//  MODULE: inner cavity (subtracted to hollow the pot)
//          Starts at base_t so the base is solid.
// ============================================================
module inner_cavity() {
    translate([0, 0, base_t])
        cylinder(
            h      = height - base_t + 0.01,   // tiny epsilon closes top gap
            r1     = bottom_inner_r,
            r2     = top_inner_r,
            center = false
        );
}

// ============================================================
//  MODULE: drainage hole  (centred in base, chamfered top)
// ============================================================
module drain_hole() {
    union() {
        // Through-bore
        cylinder(h = base_t + 0.02, r = drain_d / 2, center = false);
        // Chamfer on the top face of the base
        translate([0, 0, base_t - drain_chamfer])
            cylinder(
                h  = drain_chamfer + 0.01,
                r1 = drain_d / 2,
                r2 = drain_d / 2 + drain_chamfer,
                center = false
            );
    }
}

// ============================================================
//  MODULE: text_extrude
//
//  Extrudes a text string radially outward from the origin.
//  rot_z = 0   → text faces +Y (front)
//  rot_z = 180 → text faces −Y (back), still reads left-to-right
//
//  Transform reasoning:
//    1. text()          – 2-D glyphs in XY plane
//    2. mirror([0,1,0]) – flip Y so characters read upright after step 4
//    3. linear_extrude  – push in +Z
//    4. rotate([-90,0,0]) maps +Z → +Y  (radially outward)
//                         text Y  → Z   (vertical on pot wall)
//    5. translate([0,0,mid_z]) – centre on wall height
//    6. rotate([0,0,rot_z])    – spin to correct face
//
//  The extrusion length is deliberately larger than the pot radius;
//  all_text() clips it to the legal emboss zone.
// ============================================================
module text_extrude(name, rot_z) {
    rotate([0, 0, rot_z])
    translate([0, 0, mid_z])
    rotate([-90, 0, 0])
    mirror([0, 1, 0])
    linear_extrude(height = top_outer_r + text_depth + 10)
        text(
            name,
            size   = text_size,
            font   = font_name,
            halign = "center",
            valign = "center"
        );
}

// ============================================================
//  MODULE: all_text
//
//  Both names, clipped to the annular band that is ≤ text_depth
//  outside the outer shell surface.  Using a frustum clip means
//  the emboss depth is measured perpendicular to the tapered wall.
// ============================================================
module all_text() {
    intersection() {
        union() {
            text_extrude(name_front, 0);
            text_extrude(name_back, 180);
        }
        // Outer clip frustum: outer surface + text_depth
        cylinder(
            h      = height,
            r1     = bottom_outer_r + text_depth,
            r2     = top_outer_r    + text_depth,
            center = false
        );
    }
}

// ============================================================
//  MAIN ASSEMBLY
//
//  1. Union the shell and clipped text bumps.
//  2. Subtract inner cavity  (hollows pot AND trims text interior).
//  3. Subtract drain hole.
// ============================================================
difference() {
    union() {
        outer_shell();
        all_text();
    }
    inner_cavity();
    translate([0, 0, -0.01]) drain_hole();
}
