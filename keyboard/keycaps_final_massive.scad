// ============================================================================
// DROPPY FLAT-TOP MX-COMPATIBLE KEYCAP GENERATOR (SOFLE SPLIT LAYOUT)
// ============================================================================
// Export-Modi:
//   "preview" -> Komplette Tastatur-Vorschau (Tiefschwarz + Neon-Türkis)
//   "body"    -> Nur tiefschwarze Keycap-Körper (inkl. Homing-Bumps & Vollfüllung)
//   "legends" -> Nur neon-türkise Zeichen (für AMS/MMU Multi-Color)
//   "test"    -> Test-Set: Flat, Homing (F), Tilted Top/Bottom, Thumb

export_mode = "preview"; // "preview", "body", "legends", "test"

// --- Physische Maße (MX-Raster mit weichem "Droppy" Glas-Tropfen-Profil) ---
unit         = 19.05;   // Standard MX-Raster
cap_w        = 18.25;   // 1u Basisbreite
cap_h        = 4.27;    // Gesamthöhe der Tastenhülle (-30 % von 6.10)
top_thick    = 1.40;    // Deckendicke oben
wall_thick   = 1.15;    // Seitenwandstärke

// --- "Droppy" Rundungs-Parameter (Keine Ecken & Kanten) ---
corner_r     = 3.40;    // Weicher Eckenradius an der Basis
base_round   = 0.55;    // Verrundung der unteren Außenkante
taper_xy     = 1.15;    // Sanfte Verjüngung von unten nach oben
edge_r       = 1.16;    // Kantenrundung zur Oberseite (proportional -30 % von 1.65)
tilt_deg     = 15.0;    // Ergonomische Neigung für obere & untere Reihe
tilt_z_comp  = 0.45;    // Höhenausgleich bei geneigten Tasten
thumb_drop   = 1.02;    // Daumen-Absenkung vorne (proportional -30 % von 1.45)

// --- MX-Stem (Kreuzaufnahme) ---
stem_d       = 5.50;    // Außendurchmesser des MX-Zylinders
stem_h       = 5.00;    // Höhe des Zylinders unverändert (ragt unten heraus)
cross_len    = 4.15;    // Länge der Kreuzschlitze
cross_w      = 1.22;    // Breite der Kreuzschlitze

// --- Nahtlose 360°-Parabel-Vollfüllung (ohne Trennfugen, innen 0 -> außen z=0) ---
fill_enable   = true;   // Komplette dichte Füllung aktivieren
fill_ang_segs = 72;     // Umfangs-Auflösung der geschlossenen Parabelschale
fill_power    = 2.0;    // Parabel-Exponent (1 - (1-t)^2 -> 2/3 Fläche = max. Masse)
fill_segs     = 12;     // Segmente entlang der Parabelkurve

// --- Legenden & Taktile Homing-Buckel ---
legend_depth = 0.55;    // Tiefe der Einlassung bündig in der flachen Oberseite
bump_h       = 0.36;    // Höhe des abgerundeten Homing-Stegs
bump_len     = 3.60;    // Breite des Homing-Stegs
font_main    = "DejaVu Sans:style=Bold";
font_mono    = "DejaVu Sans Mono:style=Bold";

$fn = 36;

// ============================================================================
// FARBEN (Für Vorschau)
// ============================================================================
col_black = [0.10, 0.11, 0.12];
col_cyan  = [0.00, 0.92, 0.88];

// ============================================================================
// HAUPTSTEUERUNG
// ============================================================================
if (export_mode == "test") {
    translate([0, 0, 0])
        keycap(1, "F", "", "", bump=true, profile="flat");
    translate([unit * 1.3, 0, 0])
        keycap(1, "E", "", "€", profile="tilted", tilt_dir=1);   // Obere Reihe (zur Person geneigt)
    translate([unit * 2.6, 0, 0])
        keycap(1, "C", "", "", profile="tilted", tilt_dir=-1);  // Untere Reihe (zur Home-Row geneigt)
    translate([unit * 3.9, 0, 0])
        keycap(1, "", "", "", icon="fish", bump=true, profile="thumb");
    translate([unit * 5.4, 0, 0])
        keycap(1.5, "Space", "", "", size=3.3, profile="thumb", stem_x=-8.84);
} else {
    sofle_layout();
}

// ============================================================================
// SOFLE KEYBOARD LAYOUT
// ============================================================================
// Profile:
//   "flat"   -> 100 % flache Laptop-Oberfläche mit weich verrundeten Droppy-Rändern
//   "tilted" -> 100 % flache Oberfläche, 15° geneigt (tilt_dir = 1: obere Reihe, -1: untere Reihe)
//   "thumb"  -> Flache Mitte mit weich abgerundeter Daumen-Rampe vorne

module sofle_layout() {
    // --- LINKE HÄLFTE ---
    // Reihe 0 (Zahlenreihe -> zur Person / Home-Row geneigt: tilt_dir = 1)
    place(0, 0) keycap(1, "°", "^", "", profile="tilted", tilt_dir=1);
    place(1, 0) keycap(1, "!", "1", "", profile="tilted", tilt_dir=1);
    place(2, 0) keycap(1, "\"", "2", "²", profile="tilted", tilt_dir=1);
    place(3, 0) keycap(1, "§", "3", "³", profile="tilted", tilt_dir=1);
    place(4, 0) keycap(1, "$", "4", "", profile="tilted", tilt_dir=1);
    place(5, 0) keycap(1, "%", "5", "", profile="tilted", tilt_dir=1);

    // Reihe 1 (QWERT -> 100 % flach)
    place(0, 1)   keycap(1, "", "", "", icon="skull", profile="flat");
    place(1, 1)   keycap(1, "Q", "", "@", profile="flat");
    place(2, 1)   keycap(1, "W", "", "", profile="flat");
    place(3, 1)   keycap(1, "E", "", "€", profile="flat");
    place(4, 1)   keycap(1, "R", "", "", profile="flat");
    place(5, 1)   keycap(1, "T", "", "", profile="flat");
    place(6, 1.5) keycap(1, "Home", "", "", size=2.9, profile="flat");

    // Reihe 2 (ASDFG - Home Row -> 100 % flach, Homing-Buckel auf F)
    place(0, 2)   keycap(1, "Esc", "", "", size=3.3, profile="flat");
    place(1, 2)   keycap(1, "A", "", "", profile="flat");
    place(2, 2)   keycap(1, "S", "", "", profile="flat");
    place(3, 2)   keycap(1, "D", "", "", profile="flat");
    place(4, 2)   keycap(1, "F", "", "", bump=true, profile="flat"); // Homing-Buckel auf F
    place(5, 2)   keycap(1, "G", "", "", profile="flat");
    place(6, 2.5) keycap(1, "End", "", "", size=3.1, profile="flat");

    // Reihe 3 (YXCVB -> von Person weg / zur Home-Row geneigt: tilt_dir = -1)
    place(0, 3)   keycap(1, ">", "<", "|", profile="tilted", tilt_dir=-1);
    place(1, 3)   keycap(1, "Y", "", "", profile="tilted", tilt_dir=-1);
    place(2, 3)   keycap(1, "X", "", "", profile="tilted", tilt_dir=-1);
    place(3, 3)   keycap(1, "C", "", "", profile="tilted", tilt_dir=-1);
    place(4, 3)   keycap(1, "V", "", "", profile="tilted", tilt_dir=-1);
    place(5, 3)   keycap(1, "B", "", "", profile="tilted", tilt_dir=-1);
    place(6, 3.5) keycap(1, "", "", "", icon="triangle", profile="flat"); // Nach oben zeigendes Dreieck

    // Reihe 4 (Daumencluster Links -> runde Daumen-Rampe, Homing-Buckel auf Fish)
    place(1, 4)     keycap(1, "LAlt", "", "", size=3.2, profile="thumb");
    place(2, 4)     keycap(1, "</>", "", "", size=3.4, profile="thumb");
    place(3, 4)     keycap(1, "", "", "", icon="fish", bump=true, profile="thumb"); // Homing-Buckel auf Fish
    place(4, 4.1)   keycap(1, "", "", "", icon="arrow_up", profile="thumb");
    place(5.1, 4.3) keycap(1, "", "", "", icon="paw", profile="thumb");

    // --- RECHTE HÄLFTE (Versatz um 8.5 Einheiten nach rechts) ---
    rx = 8.5;
    // Reihe 0 (zur Person / Home-Row geneigt: tilt_dir = 1)
    place(rx+1, 0) keycap(1, "&", "6", "", profile="tilted", tilt_dir=1);
    place(rx+2, 0) keycap(1, "/", "7", "{", profile="tilted", tilt_dir=1);
    place(rx+3, 0) keycap(1, "(", "8", "[", profile="tilted", tilt_dir=1);
    place(rx+4, 0) keycap(1, ")", "9", "]", profile="tilted", tilt_dir=1);
    place(rx+5, 0) keycap(1, "=", "0", "}", profile="tilted", tilt_dir=1);
    place(rx+6, 0) keycap(1, "?", "ß", "\\", profile="tilted", tilt_dir=1);

    // Reihe 1 (TZUIOP -> 100 % flach)
    place(rx+0, 1.5) keycap(1, "T", "", "", profile="flat");
    place(rx+1, 1)   keycap(1, "Z", "", "", profile="flat");
    place(rx+2, 1)   keycap(1, "U", "", "", profile="flat");
    place(rx+3, 1)   keycap(1, "I", "", "", profile="flat");
    place(rx+4, 1)   keycap(1, "O", "", "", profile="flat");
    place(rx+5, 1)   keycap(1, "P", "", "", profile="flat");
    place(rx+6, 1)   keycap(1, "Del", "", "", size=3.3, profile="flat");

    // Reihe 2 (G + Pfeile + # + Dreieck -> Homing-Buckel auf Pfeil links & Dreieck)
    place(rx+0, 2.5) keycap(1, "G", "", "", profile="flat");
    place(rx+1, 2)   keycap(1, "", "", "", icon="arrow_left", bump=true, profile="flat");   // Homing-Buckel (H-Position)
    place(rx+2, 2)   keycap(1, "", "", "", icon="arrow_down", profile="flat");
    place(rx+3, 2)   keycap(1, "", "", "", icon="arrow_up", profile="flat");
    place(rx+4, 2)   keycap(1, "", "", "", icon="arrow_right", profile="flat");
    place(rx+5, 2)   keycap(1, "'", "#", "", profile="flat");
    place(rx+6, 2)   keycap(1, "", "", "", icon="inv_triangle", bump=true, profile="flat"); // Homing-Buckel auf Dreieck

    // Reihe 3 (BNM,.- -> zur Home-Row geneigt: tilt_dir = -1)
    place(rx+0, 3.5) keycap(1, "B", "", "", profile="flat");
    place(rx+1, 3)   keycap(1, "N", "", "", profile="tilted", tilt_dir=-1);
    place(rx+2, 3)   keycap(1, "M", "", "µ", profile="tilted", tilt_dir=-1);
    place(rx+3, 3)   keycap(1, ";", ",", "", profile="tilted", tilt_dir=-1);
    place(rx+4, 3)   keycap(1, ":", ".", "", profile="tilted", tilt_dir=-1);
    place(rx+5, 3)   keycap(1, "PgUp", "", "", size=2.9, profile="tilted", tilt_dir=-1);
    place(rx+6, 3)   keycap(1, "PgDown", "", "", size=2.5, profile="tilted", tilt_dir=-1);

    // Reihe 4 (Daumencluster Rechts -> runde Daumen-Rampe, Homing-Buckel auf Num)
    // stem_x=-8.84: linker Zylinderrand liegt ca. 16.5 % von links Richtung Mitte (bündig in Innenwand)
    place(rx+0.2, 4.7) rotate([0, 0, -25]) keycap(1.5, "Space", "", "", size=3.4, profile="thumb", stem_x=-8.84);
    place(rx+1.4, 4.1) keycap(1, "Ctrl", "", "", size=3.3, profile="thumb");
    place(rx+2.5, 4.0) keycap(1, "Num", "", "", size=3.3, bump=true, profile="thumb"); // Homing-Buckel auf Num
    place(rx+3.6, 4.0) keycap(1, "_", "-", "", profile="thumb");
    place(rx+4.7, 4.0) keycap(1, "RAlt", "", "", size=3.2, profile="thumb");
}

module place(col, row) {
    stagger = (col == 2 || col == 11.5) ? 0.18 : ((col == 3 || col == 12.5) ? 0.28 : 0);
    translate([col * unit, -(row - stagger) * unit, 0])
        children();
}

// ============================================================================
// DROPPY FLAT-TOP KEYCAP-GEOMETRIE (OHNE NEGATIVE X-ROTATION IN HULL)
// ============================================================================
module keycap(u=1, tl="", bl="", br="", size=4.1, bump=false, icon="", profile="flat", tilt_dir=1, stem_x=0) {
    w = cap_w + (u - 1) * unit;
    d = cap_w;

    if (profile == "tilted" && tilt_dir < 0) {
        // Nutzt exakt die funktionierende tilt_dir = 1 Geometrie aus Reihe 0
        // und dreht die fertige Taste um 180° um Z (Legenden bleiben aufrecht!)
        rotate([0, 0, 180])
            keycap_dispatch(w, d, tl, bl, br, size, bump, icon, profile="tilted", tilt_dir=1, flip_legend=true, stem_x=stem_x);
    } else {
        keycap_dispatch(w, d, tl, bl, br, size, bump, icon, profile=profile, tilt_dir=tilt_dir, flip_legend=false, stem_x=stem_x);
    }
}

module keycap_dispatch(w, d, tl, bl, br, size, bump, icon, profile, tilt_dir, flip_legend=false, stem_x=0) {
    if (export_mode == "preview") {
        color(col_black)
            keycap_body(w, d, tl, bl, br, size, bump, icon, profile, tilt_dir, flip_legend, stem_x);
        color(col_cyan)
            keycap_legends(w, d, tl, bl, br, size, icon, profile, tilt_dir, expand=0, flip_legend=flip_legend);
    } else if (export_mode == "body") {
        keycap_body(w, d, tl, bl, br, size, bump, icon, profile, tilt_dir, flip_legend, stem_x);
    } else if (export_mode == "legends") {
        keycap_legends(w, d, tl, bl, br, size, icon, profile, tilt_dir, expand=0, flip_legend=flip_legend);
    }
}

// Platziert unskalierte Kugeln entlang einer Kante (vordere oder hintere Eckenbögen)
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
                sphere(r=r_sphere, $fn=24);
        }
    }
}

// Platziert unskalierte Kugeln entlang aller 4 Eckenbögen
module sphere_rounded_rect(half_x, half_y, z_center, r_sphere, r_xy_corner) {
    sphere_rounded_row(half_x,  half_y,  1, z_center, r_sphere, r_xy_corner);
    sphere_rounded_row(half_x, -half_y, -1, z_center, r_sphere, r_xy_corner);
}

module droppy_volume(w, d, h_top, inset_xy=0, profile="flat", tilt_dir=1) {
    bw = w - inset_xy * 2;
    bd = d - inset_xy * 2;

    r_b   = max(0.35, base_round - inset_xy * 0.25);
    r_bot = max(r_b + 0.2, corner_r - inset_xy);

    r_e   = max(0.55, edge_r - inset_xy * 0.35);
    r_top = max(r_e + 0.2, r_bot - taper_xy);
    top_hx = max(r_top + 0.2, bw * 0.5 - taper_xy);
    top_hy = max(r_top + 0.2, bd * 0.5 - taper_xy);

    hull() {
        // 1. Weich abgerundete Basis-Schürze
        sphere_rounded_rect(bw * 0.5, bd * 0.5, r_b, r_b, r_bot);

        // 2. Sanfte mittlere Bauch-Wölbung
        mid_inset = taper_xy * 0.35;
        r_mid_s   = r_b * 1.25;
        sphere_rounded_rect(
            bw * 0.5 - mid_inset,
            bd * 0.5 - mid_inset,
            h_top * 0.45,
            r_mid_s,
            max(r_mid_s + 0.2, r_bot - mid_inset)
        );

        // 3. Flache Oberseite mit großzügiger Tropfen-Rundung rundherum
        if (profile == "tilted") {
            translate([0, 0, h_top + tilt_z_comp])
                rotate([tilt_deg * tilt_dir, 0, 0])
                    sphere_rounded_rect(top_hx, top_hy, -r_e, r_e, r_top);
        } else if (profile == "thumb") {
            // Hinterer und mittlerer Bereich 100 % flach für das Zeichen
            sphere_rounded_row(top_hx, top_hy, 1, h_top - r_e, r_e, r_top);
            sphere_rounded_row(top_hx, -bd * 0.15, -1, h_top - r_e, r_e, r_e + 0.1);
            // Sanfter, runder Bogen nach vorne unten (-Y) für den Daumen
            y_mid_front = (-bd * 0.15 - top_hy) * 0.5;
            sphere_rounded_row(top_hx, y_mid_front, -1, h_top - r_e - thumb_drop * 0.35, r_e, r_top * 0.85);
            sphere_rounded_row(top_hx, -top_hy,     -1, h_top - r_e - thumb_drop,        r_e, r_top);
        } else {
            // "flat": 100 % ebene Laptop-Tastenfläche
            sphere_rounded_rect(top_hx, top_hy, h_top - r_e, r_e, r_top);
        }
    }
}

module on_top_surface(profile, tilt_dir) {
    if (profile == "tilted") {
        translate([0, 0, cap_h + tilt_z_comp])
            rotate([tilt_deg * tilt_dir, 0, 0])
                children();
    } else {
        translate([0, 0, cap_h])
            children();
    }
}

module keycap_body(w, d, tl, bl, br, size, bump, icon, profile, tilt_dir, flip_legend=false, stem_x=0) {
    difference() {
        union() {
            droppy_volume(w, d, cap_h, inset_xy=0, profile=profile, tilt_dir=tilt_dir);
            if (bump) {
                tactile_homing_bar(d, profile);
            }
        }

        // Innenraum aushöhlen
        translate([0, 0, -0.05])
            droppy_volume(w, d, cap_h - top_thick + 0.05, inset_xy=wall_thick, profile=profile, tilt_dir=tilt_dir);

        // Gravur für die Legenden abziehen
        on_top_surface(profile, tilt_dir)
            translate([0, 0, -legend_depth])
                extrude_legend_2d(w, d, tl, bl, br, size, icon, h=legend_depth + 0.6, expand=0.04, flip_legend=flip_legend);
    }

    stem_x_local = flip_legend ? -stem_x : stem_x;

    // Nahtlose 360°-Parabel-Vollfüllung (komplett dicht ohne Trennfugen)
    if (fill_enable) {
        parabolic_solid_fill(w, d, profile, tilt_dir, stem_x_local);
    }

    // MX-Stem hinzufügen (volle stem_h = 5.0 mm bleibt erhalten -> ragt unten heraus)
    h_center = cap_h + (profile == "tilted" ? tilt_z_comp : 0);
    stem_top_z   = h_center - top_thick + 0.35;
    stem_z_start = stem_top_z - stem_h;
    translate([stem_x_local, 0, stem_z_start])
        mx_stem(stem_h);
}

// ============================================================================
// NAHTLOSE 360°-PARABEL-VOLLFÜLLUNG (EIN GESCHLOSSENES POLYHEDRON PRO TASTE)
// ============================================================================
function clamp01(v) = max(0, min(1, v));

function sd_rrect(x, y, hx, hy, cr) =
    let(
        qx = abs(x) - (hx - cr),
        qy = abs(y) - (hy - cr)
    )
    norm([max(qx, 0), max(qy, 0)]) + min(max(qx, qy), 0) - cr;

function ray_to_rrect(sx, dx, dy, hx, hy, cr, r_lo=0, r_hi=40, steps=14) =
    steps == 0 ? r_lo :
    let(
        mid = (r_lo + r_hi) * 0.5,
        d   = sd_rrect(sx + dx * mid, dy * mid, hx, hy, cr)
    )
    d < 0 ? ray_to_rrect(sx, dx, dy, hx, hy, cr, mid, r_hi, steps - 1)
          : ray_to_rrect(sx, dx, dy, hx, hy, cr, r_lo, mid, steps - 1);

function cavity_roof_z(y, d, profile) =
    let(
        h_flat  = cap_h - top_thick,
        bd_in   = d - wall_thick * 2,
        y_flat  = -bd_in * 0.15,
        y_front = -(bd_in * 0.5 - taper_xy)
    )
    profile == "tilted" ?
        h_flat + tilt_z_comp + y * tan(tilt_deg) :
    profile == "thumb" ?
        (y >= y_flat ? h_flat :
         h_flat - thumb_drop * clamp01((y_flat - y) / max(0.1, y_flat - y_front))) :
        h_flat;

module parabolic_solid_fill(w, d, profile, tilt_dir, sx=0) {
    // +0.25 mm über Innenwand hinaus -> intersection() schneidet exakt 0.15 mm in Wand/Decke
    in_hx       = w * 0.5 - wall_thick + 0.25;
    in_hy       = d * 0.5 - wall_thick + 0.25;
    in_cr       = max(0.35, corner_r - wall_thick);
    r_in        = stem_d * 0.5 - 0.15; // dockt 0.15 mm fest in der MX-Zylinderwand an
    n_ang       = max(16, fill_ang_segs);
    segs        = max(2, fill_segs);
    ring_stride = segs + 1;

    pts = [
        for (k = [0 : n_ang - 1])
            let(
                ang   = k * 360 / n_ang,
                dx    = cos(ang),
                dy    = sin(ang),
                r_out = max(r_in + 0.05, ray_to_rrect(sx, dx, dy, in_hx, in_hy, in_cr))
            )
            for (i = [0 : segs])
                let(
                    t     = i / segs,
                    r     = r_in + (r_out - r_in) * t,
                    x     = sx + r * dx,
                    y     = r * dy,
                    z_rf  = cavity_roof_z(y, d, profile),
                    frac  = 1 - pow(1 - t, fill_power),
                    z_bot = max(0, z_rf * (1 - frac)),
                    z_top = max(z_rf + 1.2, z_bot + 0.5)
                )
                for (p = [[x, y, z_bot], [x, y, z_top]]) p
    ];

    faces = concat(
        // Unten (durchgehende Parabel-Fläche, Normale nach -Z)
        [for (k = [0 : n_ang - 1])
            let(nk = (k + 1) % n_ang)
            for (i = [0 : segs - 1])
                let(
                    b00 = (k  * ring_stride + i)     * 2,
                    b10 = (k  * ring_stride + i + 1) * 2,
                    b01 = (nk * ring_stride + i)     * 2,
                    b11 = (nk * ring_stride + i + 1) * 2
                )
                for (f = [[b00, b10, b11], [b00, b11, b01]]) f],
        // Oben (über Deckenhöhe, durch intersection() beschnitten, Normale nach +Z)
        [for (k = [0 : n_ang - 1])
            let(nk = (k + 1) % n_ang)
            for (i = [0 : segs - 1])
                let(
                    t00 = (k  * ring_stride + i)     * 2 + 1,
                    t10 = (k  * ring_stride + i + 1) * 2 + 1,
                    t01 = (nk * ring_stride + i)     * 2 + 1,
                    t11 = (nk * ring_stride + i + 1) * 2 + 1
                )
                for (f = [[t00, t01, t11], [t00, t11, t10]]) f],
        // Innenwand am MX-Zylinder (i = 0)
        [for (k = [0 : n_ang - 1])
            let(
                nk = (k + 1) % n_ang,
                b0 = (k  * ring_stride) * 2,
                b1 = (nk * ring_stride) * 2
            )
            for (f = [[b0, b1, b1 + 1], [b0, b1 + 1, b0 + 1]]) f],
        // Außenwand (i = segs)
        [for (k = [0 : n_ang - 1])
            let(
                nk = (k + 1) % n_ang,
                b0 = (k  * ring_stride + segs) * 2,
                b1 = (nk * ring_stride + segs) * 2
            )
            for (f = [[b0, b0 + 1, b1 + 1], [b0, b1 + 1, b1]]) f]
    );

    intersection() {
        translate([0, 0, -0.05])
            droppy_volume(w, d, cap_h - top_thick + 0.20, inset_xy=wall_thick - 0.15, profile=profile, tilt_dir=tilt_dir);
        polyhedron(points=pts, faces=faces, convexity=10);
    }
}

// Klassischer, weich verrundeter Homing-Buckel unten auf der Tastenfläche
module tactile_homing_bar(d, profile) {
    y_pos = (profile == "thumb") ? -d * 0.20 : -d * 0.24;
    z_pos = (profile == "thumb") ? (cap_h - thumb_drop * 0.12) : cap_h;

    translate([0, y_pos, z_pos])
        hull() {
            translate([-(bump_len * 0.5 - bump_h), 0, 0]) sphere(r=bump_h, $fn=24);
            translate([ (bump_len * 0.5 - bump_h), 0, 0]) sphere(r=bump_h, $fn=24);
        }
}

module mx_stem(h) {
    difference() {
        cylinder(d=stem_d, h=h);
        translate([-cross_len/2, -cross_w/2, -0.1])
            cube([cross_len, cross_w, h + 0.2]);
        translate([-cross_w/2, -cross_len/2, -0.1])
            cube([cross_w, cross_len, h + 0.2]);
    }
}

module keycap_legends(w, d, tl, bl, br, size, icon, profile, tilt_dir, expand=0, flip_legend=false) {
    intersection() {
        droppy_volume(w, d, cap_h, inset_xy=0, profile=profile, tilt_dir=tilt_dir);
        on_top_surface(profile, tilt_dir)
            translate([0, 0, -legend_depth])
                extrude_legend_2d(w, d, tl, bl, br, size, icon, h=legend_depth + 0.5, expand=expand, flip_legend=flip_legend);
    }
}

module extrude_legend_2d(w, d, tl, bl, br, size, icon, h=0.6, expand=0, flip_legend=false) {
    rotate([0, 0, flip_legend ? 180 : 0]) {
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
    // Hohl-Dreieck (Spitze zeigt nach oben)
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
    // Hohl-Dreieck (Spitze zeigt nach unten)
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