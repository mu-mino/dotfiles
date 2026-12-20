// ============================================================================
// FINALE MX-KEYCAPS (SOFLE SPLIT, FLACH + RUNDE DAUMENTASTEN, 100 % MX-NORM)
// ============================================================================
// Export-Modi:
//   "preview" -> Komplette Tastatur-Vorschau (Tiefschwarz + Type-R Rot)
//   "body"    -> Nur tiefschwarze Außenhülle
//   "legends" -> Nur roter Double-Shot-Innenkern + Stem + Rippen + Legenden
//   "test"    -> Test-Set: 4 isolierte Prototyp-Tasten

export_mode = "preview"; // "preview", "body", "legends", "test"
only_column = false;     // true -> isolierte Prototyp-Spalte 3 (links)

// --- Physische Maße (MX-Norm: voller Switch-Hub ohne Anschlag) ---
unit         = 19.05;   // Standard MX-Raster
cap_w        = 18.25;   // 1u Basisbreite
cap_h        = 8.20;    // Uniforme Höhe (genau zwischen DSA 7.4 mm & XDA 9.1 mm)
top_thick    = 1.65;    // Deckendicke oben
wall_thick   = 1.50;    // 18.25 - 2*1.50 = 15.25 mm Innenweite (Switch passt frei rein)

// --- "Droppy" Rundungs-Parameter (NUR für Daumentasten / profile = "thumb") ---
corner_r     = 3.40;    // Weicher Eckenradius an der unteren Daumenbasis (-Y)
base_round   = 0.55;    // Verrundung der unteren Außenkante
taper_xy     = 1.15;    // Sanfte Verjüngung von unten nach oben vorne
edge_r       = 1.16;    // Kantenrundung zur Oberseite vorne
thumb_drop   = 1.02;    // Daumen-Absenkung vorne

// --- Double-Shot Innenkern & Versteifungsrippen (echtes MX-Vorbild) ---
ds_enable    = true;    // true = zweiter massiver Innenkern + Stem + Rippen in Akzentfarbe
ds_wall      = 0.65;    // Dünne Innenschürze eng an der Außenwand
ds_height    = 4.00;    // Nur entlang der Außenwand (frei im Switch-Zentrum)
rib_enable   = true;    // true = 4 innere Kreuz-/Führungsrippen
rib_thick    = 1.15;    // Kräftige Rippe direkt an der Stem-Wurzel
rib_height   = 1.35;    // MAX. 1.35 mm unter der Decke -> voller 4.0 mm Switch-Hub frei

// --- Roter Akzent-Rahmen für Homing-Tasten (bump = true) ---
frame_inset  = 1.65;    // Abstand des Rahmens zu den Außenkanten
frame_w      = 0.45;    // Strichstärke des Rahmens

// --- MX-Stem (exakte Cherry-MX-Norm, unten bündig auf z = 0.00 mm) ---
stem_d       = 5.60;    // Stabiler Außendurchmesser
stem_h       = 6.70;    // Exakt bündig zur Keycap-Unterkante (8.20 - 1.65 + 0.15 = 6.70)
cross_len    = 4.10;    // Normgerechte Kreuzschlitz-Länge für FDM
cross_w      = 1.25;    // Normgerechte Kreuzschlitz-Breite für FDM

// --- Legenden & Taktile Homing-Buckel ---
legend_depth = 0.65;    // Tiefe der Einlassung bündig in der Oberseite
bump_h       = 0.36;    // Höhe des Homing-Stegs
bump_len     = 3.60;    // Breite des Homing-Stegs
font_main    = "DejaVu Sans:style=Bold";
font_mono    = "DejaVu Sans Mono:style=Bold";

$fn = 36;

// ============================================================================
// FARBEN (Tiefschwarz + Gateron × Sillyworks Type R Rot)
// ============================================================================
col_body   = [0.10, 0.11, 0.12];
col_accent = [0.68, 0.13, 0.13];

// ============================================================================
// HAUPTSTEUERUNG
// ============================================================================
if (only_column) {
    prototype_column();
} else if (export_mode == "test") {
    translate([0, 0, 0])          keycap(1, "F", "", "", bump=true, profile="flat");
    translate([unit * 1.3, 0, 0]) keycap(1, "E", "", "€", profile="flat");
    translate([unit * 2.6, 0, 0]) keycap(1, "C", "", "", profile="flat");
    translate([unit * 3.9, 0, 0]) keycap(1, "", "", "", icon="fish", bump=true, profile="thumb");
} else {
    sofle_layout();
}

// ============================================================================
// ISOLIERTE PROTOTYP-SPALTE 3 (LINKS: 3, E, D, C, Fish)
// ============================================================================
module prototype_column() {
    translate([-3 * unit, (2 - 0.28) * unit, 0]) {
        place(3, 0) keycap(1, "§", "3", "³", profile="flat");
        place(3, 1) keycap(1, "E", "", "€", profile="flat");
        place(3, 2) keycap(1, "D", "", "", profile="flat");
        place(3, 3) keycap(1, "C", "", "", profile="flat");
        place(3, 4) keycap(1, "", "", "", icon="fish", bump=true, profile="thumb");
    }
}

// ============================================================================
// SOFLE KEYBOARD LAYOUT
// ============================================================================
module sofle_layout() {
    // --- LINKE HÄLFTE ---
    place(0, 0) keycap(1, "°", "^", "");
    place(1, 0) keycap(1, "!", "1", "");
    place(2, 0) keycap(1, "\"", "2", "²");
    place(3, 0) keycap(1, "§", "3", "³");
    place(4, 0) keycap(1, "$", "4", "");
    place(5, 0) keycap(1, "%", "5", "");

    place(0, 1)   keycap(1, "", "", "", icon="skull");
    place(1, 1)   keycap(1, "Q", "", "@", bump=true);
    place(2, 1)   keycap(1, "W", "", "");
    place(3, 1)   keycap(1, "E", "", "€");
    place(4, 1)   keycap(1, "R", "", "");
    place(5, 1)   keycap(1, "T", "", "");
    place(6, 1.5) keycap(1, "Home", "", "", size=2.9);

    place(0, 2)   keycap(1, "Esc", "", "", size=3.3);
    place(1, 2)   keycap(1, "A", "", "");
    place(2, 2)   keycap(1, "S", "", "");
    place(3, 2)   keycap(1, "D", "", "");
    place(4, 2)   keycap(1, "F", "", "", bump=true);
    place(5, 2)   keycap(1, "G", "", "");
    place(6, 2.5) keycap(1, "End", "", "", size=3.1);

    place(0, 3)   keycap(1, ">", "<", "|", bump=true);
    place(1, 3)   keycap(1, "Y", "", "");
    place(2, 3)   keycap(1, "X", "", "");
    place(3, 3)   keycap(1, "C", "", "");
    place(4, 3)   keycap(1, "V", "", "");
    place(5, 3)   keycap(1, "B", "", "");
    place(6, 3.5) keycap(1, "", "", "", icon="triangle");

    // Daumentasten mit Rundung vorne (profile="thumb")
    place(1, 4)     keycap(1, "LAlt", "", "", size=3.2, profile="thumb");
    place(2, 4)     keycap(1, "</>", "", "", size=3.4, profile="thumb");
    place(3, 4)     keycap(1, "", "", "", icon="fish", bump=true, profile="thumb");
    place(4, 4.1)   keycap(1, "", "", "", icon="arrow_up", profile="thumb");
    place(5.1, 4.5) keycap(1, "", "", "", icon="paw", profile="thumb");

    // --- RECHTE HÄLFTE ---
    rx = 8.5;
    place(rx+1, 0) keycap(1, "&", "6", "");
    place(rx+2, 0) keycap(1, "/", "7", "{");
    place(rx+3, 0) keycap(1, "(", "8", "[");
    place(rx+4, 0) keycap(1, ")", "9", "]");
    place(rx+5, 0) keycap(1, "=", "0", "}");
    place(rx+6, 0) keycap(1, "?", "ß", "\\", bump=true);

    place(rx+0, 1.5) keycap(1, "T", "", "");
    place(rx+1, 1)   keycap(1, "Z", "", "");
    place(rx+2, 1)   keycap(1, "U", "", "");
    place(rx+3, 1)   keycap(1, "I", "", "");
    place(rx+4, 1)   keycap(1, "O", "", "");
    place(rx+5, 1)   keycap(1, "P", "", "", bump=true);
    place(rx+6, 1)   keycap(1, "Del", "", "", size=3.3);

    place(rx+0, 2.5) keycap(1, "G", "", "");
    place(rx+1, 2)   keycap(1, "", "", "", icon="arrow_left", bump=true);
    place(rx+2, 2)   keycap(1, "", "", "", icon="arrow_down");
    place(rx+3, 2)   keycap(1, "", "", "", icon="arrow_up");
    place(rx+4, 2)   keycap(1, "", "", "", icon="arrow_right");
    place(rx+5, 2)   keycap(1, "'", "#", "");
    place(rx+6, 2)   keycap(1, "", "", "", icon="inv_triangle", bump=true);

    place(rx+0, 3.5) keycap(1, "B", "", "");
    place(rx+1, 3)   keycap(1, "N", "", "");
    place(rx+2, 3)   keycap(1, "M", "", "µ");
    place(rx+3, 3)   keycap(1, ";", ",", "");
    place(rx+4, 3)   keycap(1, ":", ".", "");
    place(rx+5, 3)   keycap(1, "PgUp", "", "", size=2.9, bump=true);
    place(rx+6, 3)   keycap(1, "PgDown", "", "", size=2.5);

    // Daumentasten rechts mit Rundung vorne (profile="thumb")
    place(rx+0.2, 4.8) rotate([0, 0, -25]) keycap(1.5, "Space", "", "", size=3.4, stem_x=-8.84, profile="thumb");
    place(rx+1.4, 4.1) keycap(1, "Ctrl", "", "", size=3.3, profile="thumb");
    place(rx+2.5, 4.0) keycap(1, "Num", "", "", size=3.3, bump=true, profile="thumb");
    place(rx+3.6, 4.0) keycap(1, "_", "-", "", profile="thumb");
    place(rx+4.7, 4.0) keycap(1, "RAlt", "", "", size=3.2, profile="thumb");
}

module place(col, row) {
    stagger = (col == 2 || col == 11.5) ? 0.18 : ((col == 3 || col == 12.5) ? 0.28 : 0);
    translate([col * unit, -(row - stagger) * unit, 0])
        children();
}

// ============================================================================
// KEYCAP-GEOMETRIE (DOUBLE-SHOT + VERSTEIFUNGSRIPPEN + RUNDE DAUMENTASTEN)
// ============================================================================
module keycap(u=1, tl="", bl="", br="", size=4.1, bump=false, icon="", stem_x=0, profile="flat") {
    w = cap_w + (u - 1) * unit;
    d = cap_w;

    if (export_mode == "preview") {
        color(col_body)   keycap_body(w, d, tl, bl, br, size, bump, icon, stem_x, profile);
        color(col_accent) keycap_insert(w, d, tl, bl, br, size, bump, icon, stem_x, profile);
    } else if (export_mode == "body") {
        keycap_body(w, d, tl, bl, br, size, bump, icon, stem_x, profile);
    } else if (export_mode == "legends") {
        keycap_insert(w, d, tl, bl, br, size, bump, icon, stem_x, profile);
    }
}

module cap_volume(w, d, h_top, inset_xy=0, profile="flat") {
    bw = w - inset_xy * 2;
    bd = d - inset_xy * 2;

    if (profile == "thumb") {
        r_b    = max(0.35, base_round - inset_xy * 0.25);
        r_bot  = max(r_b + 0.2, corner_r - inset_xy);
        r_e    = max(0.55, edge_r - inset_xy * 0.35);
        r_top  = max(r_e + 0.2, r_bot - taper_xy);
        top_hx = max(r_top + 0.2, bw * 0.5 - taper_xy);
        top_hy = max(r_top + 0.2, bd * 0.5 - taper_xy);

        mid_inset = taper_xy * 0.35;
        r_mid_s   = r_b * 1.25;

        hull() {
            // Hinten (+Y): scharfkantig & flach bündig zu den normalen Tasten
            translate([-bw * 0.5, bd * 0.5 - 0.1, 0])
                cube([bw, 0.1, h_top]);

            // Vorne (-Y): abgerundete Daumen-Kante ("Droppy")
            sphere_rounded_row(bw * 0.5, -bd * 0.5, -1, r_b, r_b, r_bot);
            sphere_rounded_row(bw * 0.5 - mid_inset, -(bd * 0.5 - mid_inset), -1, h_top * 0.45, r_mid_s, max(r_mid_s + 0.2, r_bot - mid_inset));
            sphere_rounded_row(top_hx, -bd * 0.15, -1, h_top - r_e, r_e, r_e + 0.1);
            y_mid_front = (-bd * 0.15 - top_hy) * 0.5;
            sphere_rounded_row(top_hx, y_mid_front, -1, h_top - r_e - thumb_drop * 0.35, r_e, r_top * 0.85);
            sphere_rounded_row(top_hx, -top_hy,     -1, h_top - r_e - thumb_drop,        r_e, r_top);
        }
    } else {
        translate([-bw * 0.5, -bd * 0.5, 0])
            cube([bw, bd, h_top]);
    }
}

module sphere_rounded_row(half_x, y_edge, sy_sign, z_center, r_sphere, r_xy_corner) {
    arc_r = max(0, r_xy_corner - r_sphere);
    cx = max(0.1, half_x - r_xy_corner);
    cy = y_edge - sy_sign * r_xy_corner;

    for (sx = [-1, 1]) {
        for (a = [0, 30, 60, 90]) {
            translate([
                sx * (cx + arc_r * cos(a)),
                cy + sy_sign * arc_r * sin(a),
                z_center
            ])
                sphere(r=r_sphere, $fn=32);
        }
    }
}

module homing_frame_2d(w, d, expand=0) {
    ow = w - (frame_inset - expand) * 2;
    od = d - (frame_inset - expand) * 2;
    iw = w - (frame_inset + frame_w + expand) * 2;
    id = d - (frame_inset + frame_w + expand) * 2;
    difference() {
        square([ow, od], center=true);
        square([iw, id], center=true);
    }
}

module keycap_body(w, d, tl, bl, br, size, bump, icon, stem_x=0, profile="flat") {
    d_off = (profile == "thumb") ? thumb_drop : 0;

    difference() {
        cap_volume(w, d, cap_h, inset_xy=0, profile=profile);

        translate([0, 0, -0.05])
            cap_volume(w, d, cap_h - top_thick + 0.05, inset_xy=wall_thick, profile=profile);

        translate([0, 0, cap_h - legend_depth - d_off]) {
            extrude_legend_2d(w, d, tl, bl, br, size, icon, h=legend_depth + d_off + 0.5, expand=0.04);
            if (bump) {
                linear_extrude(legend_depth + d_off + 0.5, convexity=4)
                    homing_frame_2d(w, d, expand=0.04);
            }
        }
    }

    if (bump) {
        y_pos = (profile == "thumb") ? -d * 0.20 : -d * 0.24;
        z_pos = (profile == "thumb") ? cap_h - thumb_drop * 0.12 - 0.10 : cap_h;
        translate([-bump_len * 0.5, y_pos - bump_h * 0.5, z_pos])
            cube([bump_len, bump_h, bump_h + (profile == "thumb" ? 0.10 : 0)]);
    }

    if (!ds_enable) {
        internal_structure(w, d, stem_x, profile);
    }
}

module keycap_insert(w, d, tl, bl, br, size, bump, icon, stem_x=0, profile="flat") {
    d_off = (profile == "thumb") ? thumb_drop : 0;

    intersection() {
        cap_volume(w, d, cap_h, inset_xy=0, profile=profile);
        translate([0, 0, cap_h - legend_depth - d_off]) {
            extrude_legend_2d(w, d, tl, bl, br, size, icon, h=legend_depth + d_off + 0.5, expand=0);
            if (bump) {
                linear_extrude(legend_depth + d_off + 0.5, convexity=4)
                    homing_frame_2d(w, d, expand=0);
            }
        }
    }

    if (ds_enable) {
        z_ds_start = cap_h - top_thick - ds_height;

        intersection() {
            translate([0, 0, -0.05])
                cap_volume(w, d, cap_h - top_thick + 0.05, inset_xy=wall_thick + 0.02, profile=profile);

            union() {
                translate([0, 0, cap_h - top_thick - 0.80])
                    cap_volume(w, d, 0.80, inset_xy=wall_thick + 0.02, profile=profile);

                translate([0, 0, z_ds_start])
                    difference() {
                        cap_volume(w, d, ds_height, inset_xy=wall_thick + 0.02, profile=profile);
                        translate([0, 0, -0.05])
                            cap_volume(w, d, ds_height + 0.1, inset_xy=wall_thick + ds_wall, profile=profile);
                    }
            }
        }

        internal_structure(w, d, stem_x, profile);
    }
}

module internal_structure(w, d, stem_x=0, profile="flat") {
    stem_top_z   = cap_h - top_thick + 0.15;
    stem_z_start = stem_top_z - stem_h; // exakt z = 0.00 mm (bündig mit Unterkante)

    if (rib_enable) {
        z_rib_start = cap_h - top_thick - rib_height;
        in_w = w - wall_thick * 2;
        in_d = d - wall_thick * 2;

        intersection() {
            translate([0, 0, -0.05])
                cap_volume(w, d, cap_h - top_thick + 0.05, inset_xy=wall_thick + 0.02, profile=profile);

            difference() {
                union() {
                    translate([-in_w * 0.5, -rib_thick * 0.5, z_rib_start])
                        cube([in_w, rib_thick, rib_height]);
                    translate([stem_x - rib_thick * 0.5, -in_d * 0.5, z_rib_start])
                        cube([rib_thick, in_d, rib_height]);
                }
                translate([stem_x, 0, stem_z_start - 0.1])
                    cylinder(d=stem_d - 0.2, h=stem_h + 0.2);
            }
        }
    }

    translate([stem_x, 0, stem_z_start])
        mx_stem(stem_h);
}

module mx_stem(h) {
    difference() {
        cylinder(d=stem_d, h=h);
        translate([-cross_len/2, -cross_w/2, -0.1]) cube([cross_len, cross_w, h + 0.2]);
        translate([-cross_w/2, -cross_len/2, -0.1]) cube([cross_w, cross_len, h + 0.2]);
    }
}

module extrude_legend_2d(w, d, tl, bl, br, size, icon, h=0.6, expand=0) {
    if (icon == "skull") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_skull();
    } else if (icon == "paw") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_paw();
    } else if (icon == "fish") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_fish();
    } else if (icon == "triangle") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_triangle();
    } else if (icon == "inv_triangle") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_inv_triangle();
    } else if (icon == "arrow_up") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_arrow(0);
    } else if (icon == "arrow_left") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_arrow(90);
    } else if (icon == "arrow_down") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_arrow(180);
    } else if (icon == "arrow_right") {
        linear_extrude(h, convexity=4) offset(r=expand) icon_arrow(270);
    } else {
        is_single = (bl == "" && br == "");
        if (is_single) {
            linear_extrude(h, convexity=4) offset(r=expand)
                text(tl, size=size * 0.92, font=font_main, halign="center", valign="center");
        } else {
            if (tl != "")
                translate([-w * 0.21, d * 0.19, 0])
                    linear_extrude(h, convexity=4) offset(r=expand)
                        text(tl, size=size * 0.72, font=font_main, halign="center", valign="center");
            if (bl != "")
                translate([-w * 0.21, -d * 0.19, 0])
                    linear_extrude(h, convexity=4) offset(r=expand)
                        text(bl, size=size * 0.72, font=font_main, halign="center", valign="center");
            if (br != "")
                translate([w * 0.21, -d * 0.19, 0])
                    linear_extrude(h, convexity=4) offset(r=expand)
                        text(br, size=size * 0.68, font=font_mono, halign="center", valign="center");
        }
    }
}

// ============================================================================
// VEKTOR-ICONS & PFEILE (2D)
// ============================================================================
module icon_arrow(rot_deg=0) {
    rotate([0, 0, rot_deg]) {
        translate([0, -0.65])
            square([0.95, 3.1], center=true);
        polygon(points=[
            [ 0.0,  2.45],
            [-2.05, 0.35],
            [ 2.05, 0.35]
        ]);
    }
}

module icon_skull() {
    difference() {
        union() {
            translate([0, 0.8]) circle(r=3.1);
            translate([0, -2.0]) square([3.4, 2.2], center=true);
        }
        translate([-1.2, 0.8]) rotate([0,0,45]) square([1.5, 0.45], center=true);
        translate([-1.2, 0.8]) rotate([0,0,-45]) square([1.5, 0.45], center=true);
        translate([1.2, 0.8]) rotate([0,0,45]) square([1.5, 0.45], center=true);
        translate([1.2, 0.8]) rotate([0,0,-45]) square([1.5, 0.45], center=true);
        translate([-0.8, -2.5]) square([0.4, 1.2], center=true);
        translate([0.0, -2.5])  square([0.4, 1.2], center=true);
        translate([0.8, -2.5])  square([0.4, 1.2], center=true);
    }
}

module icon_paw() {
    scale([1.2, 0.9]) translate([0, -1.2]) circle(r=2.1);
    translate([-2.5, 1.2]) rotate([0,0,20])  scale([0.8, 1.1]) circle(r=0.95);
    translate([-0.9, 2.3]) rotate([0,0,8])   scale([0.8, 1.1]) circle(r=1.0);
    translate([0.9, 2.3])  rotate([0,0,-8])  scale([0.8, 1.1]) circle(r=1.0);
    translate([2.5, 1.2])  rotate([0,0,-20]) scale([0.8, 1.1]) circle(r=0.95);
}

module icon_fish() {
    difference() {
        union() {
            translate([-0.7, 0.2]) scale([1.55, 0.95]) circle(r=2.1);
            polygon(points=[
                [2.1,  0.2],
                [4.0,  1.8],
                [3.4,  0.2],
                [4.0, -1.4]
            ]);
        }
        translate([-2.4, 0.65]) circle(r=0.45);
        translate([-1.3, 0.2]) difference() {
            circle(r=1.3);
            translate([-0.4, 0]) circle(r=1.3);
        }
    }
}

module icon_triangle() {
    difference() {
        polygon(points=[
            [-3.4, -2.4],
            [ 3.4, -2.4],
            [ 0.0,  3.2]
        ]);
        polygon(points=[
            [-2.0, -1.55],
            [ 2.0, -1.55],
            [ 0.0,  1.75]
        ]);
    }
}

module icon_inv_triangle() {
    difference() {
        polygon(points=[
            [-3.4,  2.4],
            [ 3.4,  2.4],
            [ 0.0, -3.2]
        ]);
        polygon(points=[
            [-2.0,  1.55],
            [ 2.0,  1.55],
            [ 0.0, -1.75]
        ]);
    }
}
