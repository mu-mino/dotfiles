// =============================================================================
// FINALES, BEREINIGTES MODELL (NUR LILA ECKE AN BASE_FRONT_3D ABGESCHNITTEN):
// - Nur die überstehende/kollidierende linke Spitze von base_front_3d wurde
//   senkrecht zur Teilungsebene bei x_loc = -68.0 mm abgeschnitten
//   (kb_tray_3d schneidet y_loc = 0 bei x_loc = -74.06 mm -> ca. 6 mm Luft)
// - Position/Abstand/Winkel: exakt unverändert [palm_anchor_x, palm_anchor_y - palm_ref_H],
//   -alpha = -23.55646431°
// - Handballenablage: palm_rx = 52.50 mm, palm_ry = 56.25 mm
// - Parabel unverändert: f(x_cm) = 0.09073724 * x_cm²  ≡  0.009073724 * x_mm²
// - Untere Tastaturstufe: links 8.0 mm, rechts 2.0 mm (unverändert)
// - Bodenrundung am Handballen-Zylinder: R = 10.0 mm, 20 Stufen (unverändert)
// =============================================================================

$fn = 64;
eps = 0.05;

// --- Ansichts- & Exportmodus -------------------------------------------------
show_mode               = "exploded"; // "assembly", "exploded", "part1_back", "part2_front", "base_back", "base_front", "palm_back", "palm_front"
split_explode           = 15.0;
explode_z               = 22.0;
split_gap               = 0.0;
kb_show_ghost           = false;

// --- Debug / Schalen-Optionen ------------------------------------------------
palm_shell_cutaway      = false;
palm_slots_top_open     = false;
palm_cyl_hollow         = true;
palm_cyl_hollow_through = false;
palm_cyl_wall           = 2.0;

// --- Tastaturablage: Obere Ebene & Rahmen ------------------------------------
kb_upper_h              = 9.5;
kb_clearance            = 3.5; // 0.5 mm Basis + 3.0 mm Toleranz pro Seite
kb_frame_wall           = 6.0;
kb_concave_smooth       = 3.0;
kb_frame_h_left         = kb_upper_h;
kb_frame_h_right        = kb_upper_h;
kb_upper_floor_t        = 2.0;
kb_plate_bond           = 1.5;
kb_top_chamfer          = 1.2;
kb_bottom_chamfer       = 1.0;
kb_chamfer_steps        = 5;
kb_span_x               = 168.52;

// Äußere/obere Kontur (parallel zur unteren Kontur, Abstand überall +2.0 mm)
kb_outer_pts = [
    [   0.000, 130.100], [  66.059, 135.462], [  92.977, 134.712], [ 158.721, 124.843],
    [ 158.721,  35.701], [ 110.547,  15.523], [  86.396,  14.646], [  62.117,  16.443],
    [  26.920,   8.917], [   7.411,   0.000], [  -9.798,  24.963], [  -9.798,  30.213],
    [   0.000,  35.924]
];

// Untere Kontur (exakt korrigiert auf 85/55/52/72/40/18/17/9 mm nach Offset)
kb_lower_pts = [
    [  10.040, 121.374], [  66.320, 125.942], [  92.130, 125.222], [ 144.921, 117.298],
    [ 144.921,  43.008], [ 105.241,  26.388], [  85.701,  25.678], [  68.255,  26.970],
    [  28.274,  18.420], [  10.410,  10.255], [  -0.871,  26.620], [  10.040,  32.980]
];

kb_lower_h_left         = 8.0; // Daumenseite (tiefer)
kb_lower_h_right        = 2.0; // Handballenseite (flacher)
kb_lower_h_max          = max(kb_lower_h_left, kb_lower_h_right);
kb_lower_inset_left     = 10.040;
kb_lower_corner_r       = 1.5;
kb_lower_wall           = 2.0;
kb_lower_floor_t        = 2.0;
kb_lower_span_x         = 134.881;
kb_lower_slope_x0       = kb_lower_inset_left - kb_clearance;        // 6.540 mm (innere Kante links)
kb_lower_slope_span     = kb_lower_span_x + 2.0 * kb_clearance;      // 141.881 mm (Spannweite inkl. Toleranz)
kb_lower_slope_angle    = atan((kb_lower_h_right - kb_lower_h_left) / kb_lower_slope_span);

// --- Handballenablage (rx = 52.5 mm, ry = 56.25 mm) --------------------------
palm_radius_reduction     = 0.0;
palm_rx                   = 52.5 - palm_radius_reduction;  // 57.5 - 5.0 = 52.5 mm
palm_ry                   = 56.25 - palm_radius_reduction; // 11.25 + 45.0 = 56.25 mm
palm_thickness            = 5.0;
palm_cradle_bottom_fillet = 10.0; // Radius der sehr runden Bodenkante am Zylinderboden (mm)
palm_cradle_fillet_steps  = 20;   // Glätte der Rundung

// --- Parabel der Handballen-Rinne: f(x_cm) = 0.09073724 * x_cm² --------------
palm_parab_ref_r        = 57.5;
palm_parab_ref_h        = 30.0; // in mm: 30.0 / 57.5² = 0.009073724 mm⁻¹
palm_parab_a            = palm_parab_ref_h / (palm_parab_ref_r * palm_parab_ref_r);

// --- Position & Winkel alpha (exakt wie vorherige Version) -------------------
palm_ref_A              = 55.0;
palm_ref_H              = 60.0;
palm_anchor_x           = kb_outer_pts[4][0]; // 158.721 mm
palm_anchor_y           = kb_outer_pts[4][1]; //  35.701 mm
alpha                   = acos(palm_ref_A / palm_ref_H); // 23.55646431°

// --- Zuschnitt NUR der kollidierenden Spitze an base_front_3d ----------------
front_bridge_trim_enable = true;
front_bridge_cut_x       = -68.0; // alles mit x_loc < -68.0 mm abschneiden (entspricht dem lila Stück)

// --- Stufenzylinder ----------------------------------------------------------
cyl1_d = 22.5; cyl1_h = 7.0;
cyl2_d = 20.0; cyl2_h = 3.5;
cyl3_d = 19.0; cyl3_h = 1.7;
cyl1_bot    = cyl3_h + cyl2_h;
cyl_total_h = cyl1_h + cyl2_h + cyl3_h;

// --- 2x2 Stützdreiecke an Zylinder 1 ----------------------------------------
tri_thickness           = 2.5;
tri_anchor_exact_rest   = true;
triA_a = 8.0; triA_c = 10.0; triA_b = sqrt(triA_c*triA_c - triA_a*triA_a);
triB_a = 5.0; triB_c =  7.0; triB_b = sqrt(triB_c*triB_c - triB_a*triB_a);

// --- Brücke, Puzzle-Passung & Pilotbohrungen ---------------------------------
cradle_margin           = 0.0;
fit_clearance           = 0.25;
bridge_height           = kb_upper_h;

screw_pilot_enable      = true;
screw_pilot_mode        = "conical";
screw_pilot_d_outer     = 5.2;
screw_pilot_d_tip       = 1.3;
screw_pilot_depth       = 8.0;
screw_pilot_x_list      = [-43.0, 43.0];
screw_pilot_z_list      = [4.75, 17.0];
screw_pilot_d_legacy    = 1.8;
screw_hole_depth_back   = 20.0;

// --- Verstärkungsrippen ------------------------------------------------------
gusset_enable           = true;
gusset_solid_wedge      = false;
gusset_thickness        = 5.0;
gusset_gap              = 2.0;
gusset_top_margin       = 0.6;
kb_edge_dx              = kb_outer_pts[4][0] - kb_outer_pts[5][0];
kb_edge_dy              = kb_outer_pts[4][1] - kb_outer_pts[5][1];
kb_edge_angle           = atan2(kb_edge_dy, kb_edge_dx);

// =============================================================================
// HILFSFUNKTIONEN & 2D-PROFILE
// =============================================================================

function z_parab(x) = palm_parab_a * x * x;

module kb_inner_2d() {
    if (kb_clearance > 0) offset(r = kb_clearance, $fn = 24) polygon(kb_outer_pts);
    else polygon(kb_outer_pts);
}

module kb_outer_2d() {
    offset(r = -kb_concave_smooth, $fn = 24)
        offset(r = kb_concave_smooth, $fn = 24)
            offset(r = kb_frame_wall, $fn = 36)
                kb_inner_2d();
}

module kb_lower_2d() {
    offset(r = kb_lower_corner_r, $fn = 24)
        offset(r = -kb_lower_corner_r, $fn = 24)
            polygon(kb_lower_pts);
}

module kb_lower_inner_2d() {
    if (kb_clearance > 0) offset(r = kb_clearance, $fn = 24) kb_lower_2d();
    else kb_lower_2d();
}

module kb_lower_outer_2d() {
    offset(r = kb_lower_wall, $fn = 24) kb_lower_inner_2d();
}

module palm_ellipse_2d(extra_r = 0) {
    scale([palm_rx + extra_r, palm_ry + extra_r]) circle(r = 1, $fn = 96);
}

module palm_world_transform() {
    translate([palm_anchor_x, palm_anchor_y - palm_ref_H, 0])
        rotate([0, 0, -alpha])
            children();
}

module palm_world_2d(extra_r = 0) {
    translate([palm_anchor_x, palm_anchor_y - palm_ref_H])
        rotate(-alpha)
            palm_ellipse_2d(extra_r);
}

module front_shift(dist = split_explode) {
    translate([-dist * sin(alpha), -dist * cos(alpha), 0]) children();
}

module bridge_2d() {
    hull() {
        intersection() {
            palm_world_2d(cradle_margin);
            translate([palm_anchor_x - palm_rx - 20.0, palm_anchor_y - palm_ref_H + 5.0])
                square([2.0 * (palm_rx + 20.0), palm_ry + 30.0]);
        }
        intersection() {
            offset(r = kb_frame_wall, $fn = 24) kb_inner_2d();
            translate([palm_anchor_x - 75.0, palm_anchor_y - 30.0])
                square([95.0, 50.0]);
        }
    }
}

// =============================================================================
// HANDBALLENABLAGE
// =============================================================================

module palm_shell_3d(extra_r = 0, extra_z_bot = 0, steps = 80) {
    x_lim = palm_rx + extra_r + 3.0;
    z_max = cyl_total_h + z_parab(x_lim) + palm_thickness + 10.0;
    intersection() {
        rotate([90, 0, 0])
            linear_extrude(height = 2.0 * (palm_ry + extra_r + 5.0), center = true)
                polygon(concat(
                    [for (i = [0 : steps])
                        [ -x_lim + 2.0 * x_lim * i / steps,
                          cyl_total_h + z_parab(-x_lim + 2.0 * x_lim * i / steps) + palm_thickness ]
                    ],
                    [for (i = [steps : -1 : 0])
                        [ -x_lim + 2.0 * x_lim * i / steps,
                          cyl_total_h + z_parab(-x_lim + 2.0 * x_lim * i / steps) + extra_z_bot ]
                    ]
                ));
        linear_extrude(height = z_max) palm_ellipse_2d(extra_r);
    }
}

module stepped_cylinders_3d(clr = 0) {
    translate([0, 0, clr > 0 ? -eps : 0])
        cylinder(h = cyl3_h + (clr > 0 ? 2.0 * eps : eps), r = cyl3_d / 2.0 + clr);
    translate([0, 0, cyl3_h - eps])
        cylinder(h = cyl2_h + 2.0 * eps, r = cyl2_d / 2.0 + clr);
    r1_eff = cyl1_d / 2.0 + clr;
    z1_top = cyl_total_h + z_parab(r1_eff) + 0.2;
    translate([0, 0, cyl1_bot - eps])
        cylinder(h = z1_top - (cyl1_bot - eps), r = r1_eff);
}

module palm_cyl_hollow_cut_3d() {
    r1_in = cyl1_d / 2.0 - palm_cyl_wall;
    r2_in = cyl2_d / 2.0 - palm_cyl_wall;
    r3_in = cyl3_d / 2.0 - palm_cyl_wall;
    z_top = palm_cyl_hollow_through
        ? (cyl_total_h + z_parab(palm_rx + 5.0) + palm_thickness + 15.0)
        : cyl_total_h;
    union() {
        translate([0, 0, cyl1_bot]) cylinder(h = z_top - cyl1_bot, r = r1_in);
        translate([0, 0, cyl3_h])   cylinder(h = cyl2_h + eps, r = r2_in);
        translate([0, 0, -eps])     cylinder(h = cyl3_h + 2.0 * eps, r = r3_in);
    }
}

module radial_triangle_3d(r_base, leg_horiz, leg_vert, thick, follows_parab_x = true, clr = 0, top_over = 0.25, steps = 16) {
    x0    = r_base - eps;
    x1    = r_base + leg_horiz + clr;
    z_bot = tri_anchor_exact_rest
        ? (cyl_total_h - leg_vert - clr)
        : (cyl_total_h + (follows_parab_x ? z_parab(r_base) : 0) - leg_vert - clr);

    top_pts = follows_parab_x
        ? [for (i = [0 : steps])
              [ x0 + (x1 - x0) * i / steps,
                cyl_total_h + z_parab(x0 + (x1 - x0) * i / steps) + top_over ]
          ]
        : [ [x0, cyl_total_h + top_over], [x1, cyl_total_h + top_over] ];

    rotate([90, 0, 0])
        linear_extrude(height = thick + 2.0 * clr, center = true)
            polygon(concat(top_pts, [[x0, z_bot]]));
}

module support_triangles_3d(clr = 0, top_over = 0.25) {
    r1    = cyl1_d / 2.0;
    z_max = cyl_total_h + z_parab(palm_rx + 5.0) + palm_thickness + 15.0;

    intersection() {
        linear_extrude(height = z_max) palm_ellipse_2d(clr);
        union() {
            for (ang = [0, 180]) {
                rotate([0, 0, ang])
                    radial_triangle_3d(r1, triA_a, triA_b, tri_thickness, true, clr, top_over);
            }
            for (ang = [90, 270]) {
                rotate([0, 0, ang])
                    radial_triangle_3d(r1, triB_a, triB_b, tri_thickness, false, clr, top_over);
            }
        }
    }
}

module palm_top_triangle_slots_3d(clr = fit_clearance) {
    r1     = cyl1_d / 2.0;
    z_span = cyl_total_h + z_parab(palm_rx + 5.0) + palm_thickness + 10.0;

    for (ang = [0, 180]) {
        rotate([0, 0, ang])
            translate([r1 - 0.1, -(tri_thickness / 2.0 + clr), cyl1_bot])
                cube([triA_a + clr + 0.1, tri_thickness + 2.0 * clr, z_span]);
    }
    for (ang = [90, 270]) {
        rotate([0, 0, ang])
            translate([r1 - 0.1, -(tri_thickness / 2.0 + clr), cyl1_bot])
                cube([triB_a + clr + 0.1, tri_thickness + 2.0 * clr, z_span]);
    }
}

module palm_rest_local_3d() {
    difference() {
        union() {
            if (!palm_shell_cutaway) {
                difference() {
                    palm_shell_3d(0, 0);
                    if (palm_slots_top_open) palm_top_triangle_slots_3d(fit_clearance);
                }
            }
            stepped_cylinders_3d(0);
            support_triangles_3d(0, 0.25);
        }
        if (palm_cyl_hollow) palm_cyl_hollow_cut_3d();
    }
}

module palm_puzzle_cutout_local_3d() {
    union() {
        stepped_cylinders_3d(fit_clearance);
        support_triangles_3d(fit_clearance, 2.0);
        palm_shell_3d(extra_r = fit_clearance + 1.0, extra_z_bot = -fit_clearance);
    }
}

module palm_cradle_rounded_env_3d(extra_r = 0, height = 50, fillet_r = 0, steps = palm_cradle_fillet_steps) {
    r_f = min(fillet_r, palm_rx + extra_r - 1.0, palm_ry + extra_r - 1.0, height - 0.1);
    if (r_f <= 0) {
        linear_extrude(height = height) palm_ellipse_2d(extra_r);
    } else {
        union() {
            translate([0, 0, r_f - eps])
                linear_extrude(height = height - r_f + eps)
                    palm_ellipse_2d(extra_r);
            hull() {
                for (i = [0 : steps]) {
                    t   = 90.0 * i / steps;
                    z   = r_f * (1.0 - cos(t));
                    ins = r_f * (1.0 - sin(t));
                    translate([0, 0, i == steps ? z - 0.01 : z])
                        linear_extrude(height = 0.01)
                            palm_ellipse_2d(extra_r - ins);
                }
            }
        }
    }
}

module palm_cradle_local_3d(extra_r = cradle_margin, steps = 80, bottom_fillet = palm_cradle_bottom_fillet) {
    x_lim = palm_rx + extra_r + 3.0;
    z_max = cyl_total_h + z_parab(x_lim) + 10.0;
    intersection() {
        rotate([90, 0, 0])
            linear_extrude(height = 2.0 * (palm_ry + extra_r + 5.0), center = true)
                polygon(concat(
                    [for (i = [0 : steps])
                        [ -x_lim + 2.0 * x_lim * i / steps,
                          cyl_total_h + z_parab(-x_lim + 2.0 * x_lim * i / steps) ]
                    ],
                    [ [ x_lim, 0], [-x_lim, 0] ]
                ));
        palm_cradle_rounded_env_3d(extra_r = extra_r, height = z_max, fillet_r = bottom_fillet);
    }
}

module screw_pilot_holes_local_3d() {
    if (screw_pilot_mode == "conical") {
        rx_e = palm_rx + cradle_margin;
        ry_e = palm_ry + cradle_margin;
        for (xh = screw_pilot_x_list) {
            y_entry = -ry_e * sqrt(max(0.0, 1.0 - (xh * xh) / (rx_e * rx_e)));
            for (zh = screw_pilot_z_list) {
                translate([xh, y_entry - 6.0, zh])
                    rotate([-90, 0, 0])
                        cylinder(h = 6.0 + eps, d = screw_pilot_d_outer, $fn = 32);
                translate([xh, y_entry, zh])
                    rotate([-90, 0, 0])
                        cylinder(h = screw_pilot_depth, d1 = screw_pilot_d_outer, d2 = screw_pilot_d_tip, $fn = 32);
            }
        }
    } else {
        y_start   = -(palm_ry + 25.0);
        total_len = (palm_ry + 25.0) + screw_hole_depth_back;
        for (xh = screw_pilot_x_list) {
            translate([xh, y_start, kb_upper_h / 2.0])
                rotate([-90, 0, 0])
                    cylinder(h = total_len, d = screw_pilot_d_legacy, $fn = 32);
        }
    }
}

// =============================================================================
// ZWEISTUFIGE TASTATURABLAGE, BRÜCKE & VERSTÄRKUNGSDREIECKE
// =============================================================================

module kb_slope_clip_3d() {
    slope_angle = atan((kb_frame_h_right - kb_frame_h_left) / kb_span_x);
    translate([0, 0, kb_frame_h_left])
        rotate([0, -slope_angle, 0])
            translate([-60, -90, -80])
                cube([kb_span_x + 140, 240, 80]);
}

module kb_frame_rounded_outer_3d() {
    intersection() {
        linear_extrude(height = kb_frame_h_right + 10.0) kb_outer_2d();
        translate([0, 0, -kb_top_chamfer]) kb_slope_clip_3d();
    }
    for (i = [1 : kb_chamfer_steps]) {
        t     = i / kb_chamfer_steps;
        dz    = kb_top_chamfer * t;
        inset = kb_top_chamfer * (1.0 - sqrt(max(0.0, 1.0 - t * t)));
        intersection() {
            linear_extrude(height = kb_frame_h_right + 10.0)
                offset(r = -inset, $fn = 24) kb_outer_2d();
            translate([0, 0, -kb_top_chamfer + dz]) kb_slope_clip_3d();
        }
    }
}

module kb_lower_slope_keep_above_3d(z_offset = 0.0) {
    translate([kb_lower_slope_x0, 0, -kb_lower_h_left + z_offset])
        rotate([0, kb_lower_slope_angle, 0])
            translate([-60, -90, 0])
                cube([kb_span_x + 140, 240, 80]);
}

module kb_upper_shelf_3d() {
    ch = min(kb_bottom_chamfer, kb_upper_floor_t - 0.1);
    translate([0, 0, -kb_upper_floor_t + ch])
        linear_extrude(height = kb_upper_floor_t - ch)
            offset(r = kb_plate_bond, $fn = 24) kb_inner_2d();
    for (i = [1 : kb_chamfer_steps]) {
        t     = i / kb_chamfer_steps;
        dz    = ch * t;
        inset = ch * (1.0 - sqrt(max(0.0, 1.0 - t * t)));
        translate([0, 0, -kb_upper_floor_t + ch - dz])
            linear_extrude(height = ch / kb_chamfer_steps + eps)
                offset(r = kb_plate_bond - inset, $fn = 24) kb_inner_2d();
    }
    translate([0, 0, -eps])
        linear_extrude(height = 0.4)
            difference() {
                offset(r = kb_plate_bond, $fn = 24) kb_inner_2d();
                kb_inner_2d();
            }
}

module kb_lower_outer_3d() {
    ch = min(kb_bottom_chamfer, kb_lower_floor_t - 0.1);
    intersection() {
        translate([0, 0, -kb_lower_h_max - kb_lower_floor_t - 10.0])
            linear_extrude(height = kb_lower_h_max + kb_lower_floor_t + 10.0)
                kb_lower_outer_2d();
        kb_lower_slope_keep_above_3d(-kb_lower_floor_t + ch);
    }
    for (i = [1 : kb_chamfer_steps]) {
        t     = i / kb_chamfer_steps;
        dz    = ch * t;
        inset = ch * (1.0 - sqrt(max(0.0, 1.0 - t * t)));
        intersection() {
            translate([0, 0, -kb_lower_h_max - kb_lower_floor_t - 10.0])
                linear_extrude(height = kb_lower_h_max + kb_lower_floor_t + 10.0)
                    offset(r = -inset, $fn = 24) kb_lower_outer_2d();
            kb_lower_slope_keep_above_3d(-kb_lower_floor_t + ch - dz);
        }
    }
}

module kb_lower_cavity_3d() {
    intersection() {
        translate([0, 0, -kb_lower_h_max - 10.0])
            linear_extrude(height = kb_lower_h_max + 10.0 + eps)
                kb_lower_inner_2d();
        kb_lower_slope_keep_above_3d(0.0);
    }
}

module kb_tray_3d() {
    union() {
        difference() {
            kb_frame_rounded_outer_3d();
            translate([0, 0, -eps])
                linear_extrude(height = kb_upper_h + 20.0) kb_inner_2d();
        }
        difference() {
            union() {
                kb_upper_shelf_3d();
                kb_lower_outer_3d();
            }
            kb_lower_cavity_3d();
        }
    }
}

module bridge_3d() {
    linear_extrude(height = bridge_height) bridge_2d();
}

module split_front_mask_3d(y_limit = 0.0) {
    palm_world_transform() translate([-300.0, -300.0, -60.0]) cube([600.0, 300.0 + y_limit, 180.0]);
}

module split_back_mask_3d(y_limit = 0.0) {
    palm_world_transform() translate([-300.0, y_limit, -60.0]) cube([600.0, 300.0, 180.0]);
}

module front_bridge_trim_mask_3d(x_min = front_bridge_cut_x) {
    palm_world_transform() translate([x_min, -300.0, -60.0]) cube([400.0, 600.0, 180.0]);
}

module gusset_rib_strip_3d(u_center, width) {
    translate([palm_anchor_x, palm_anchor_y, 0])
        rotate([0, 0, kb_edge_angle])
            translate([u_center - width / 2.0, -80.0, -5.0])
                cube([width, 160.0, 90.0]);
}

module bridge_gussets_3d() {
    step_u = gusset_solid_wedge ? 3.5 : (gusset_thickness + gusset_gap);
    rib_w  = gusset_solid_wedge ? (step_u + 0.8) : gusset_thickness;
    z_max  = cyl_total_h + z_parab(palm_rx + 5.0) + 15.0;

    for (u_c = [-56.0 : step_u : 7.0]) {
        hull() {
            intersection() {
                palm_world_transform()
                    translate([0, 0, -gusset_top_margin])
                        difference() {
                            palm_cradle_local_3d(extra_r = 0.0, bottom_fillet = 0);
                            translate([0, 0, -1.0])
                                linear_extrude(height = z_max) palm_ellipse_2d(-2.5);
                        }
                split_back_mask_3d(0.0);
                translate([-200.0, -200.0, kb_upper_h - 1.0]) cube([600.0, 600.0, 120.0]);
                gusset_rib_strip_3d(u_c, rib_w);
            }
            intersection() {
                translate([0, 0, kb_upper_h - 1.0])
                    linear_extrude(height = 1.0)
                        difference() {
                            bridge_2d();
                            offset(r = 2.0, $fn = 24) kb_inner_2d();
                        }
                split_back_mask_3d(0.0);
                gusset_rib_strip_3d(u_c, rib_w);
            }
        }
    }
}

module palm_base_with_bridge_3d() {
    difference() {
        union() {
            palm_world_transform() palm_cradle_local_3d(cradle_margin);
            bridge_3d();
            if (gusset_enable) bridge_gussets_3d();
        }
        translate([0, 0, -eps]) linear_extrude(height = kb_upper_h + 40.0) kb_inner_2d();
        palm_world_transform() palm_puzzle_cutout_local_3d();
        if (screw_pilot_enable) palm_world_transform() screw_pilot_holes_local_3d();
    }
}

module base_back_3d() {
    union() {
        kb_tray_3d();
        intersection() { palm_base_with_bridge_3d(); split_back_mask_3d(split_gap / 2.0); }
    }
}

module base_front_3d() {
    intersection() {
        palm_base_with_bridge_3d();
        split_front_mask_3d(-split_gap / 2.0);
        if (front_bridge_trim_enable) front_bridge_trim_mask_3d(front_bridge_cut_x);
    }
}

module palm_back_3d()  { intersection() { palm_world_transform() palm_rest_local_3d(); split_back_mask_3d(split_gap / 2.0); } }
module palm_front_3d() { intersection() { palm_world_transform() palm_rest_local_3d(); split_front_mask_3d(-split_gap / 2.0); } }

module kb_ghost_3d() {
    color([0.1, 0.55, 0.9, 0.25]) {
        linear_extrude(height = kb_upper_h) polygon(kb_outer_pts);
        intersection() {
            translate([0, 0, -kb_lower_h_max - 5.0])
                linear_extrude(height = kb_lower_h_max + 5.0 + eps) kb_lower_2d();
            kb_lower_slope_keep_above_3d(0.0);
        }
    }
}

// =============================================================================
// AUSGABE
// =============================================================================

if (show_mode == "assembly") {
    color([0.28, 0.36, 0.48]) base_back_3d();
    color([0.85, 0.45, 0.15]) palm_back_3d();
    front_shift(split_explode) {
        color([0.20, 0.52, 0.56]) base_front_3d();
        color([0.92, 0.62, 0.22]) palm_front_3d();
    }
    if (kb_show_ghost) kb_ghost_3d();
} else if (show_mode == "exploded") {
    color([0.28, 0.36, 0.48]) base_back_3d();
    color([0.85, 0.45, 0.15]) translate([0, 0, explode_z]) palm_back_3d();
    front_shift(split_explode) {
        color([0.20, 0.52, 0.56]) base_front_3d();
        color([0.92, 0.62, 0.22]) translate([0, 0, explode_z]) palm_front_3d();
    }
    if (kb_show_ghost) kb_ghost_3d();
} else if (show_mode == "part1_back") {
    base_back_3d(); palm_back_3d();
} else if (show_mode == "part2_front") {
    base_front_3d(); palm_front_3d();
} else if (show_mode == "base_back") {
    base_back_3d();
} else if (show_mode == "base_front") {
    base_front_3d();
} else if (show_mode == "palm_back") {
    palm_back_3d();
} else if (show_mode == "palm_front") {
    palm_front_3d();
}
