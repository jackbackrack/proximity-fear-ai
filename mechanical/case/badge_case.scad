// Proximity Fear Badge - pebble case (v3): front shell + back cup + button plunger.
//
// A pebble rounded all the way round: the edge is one half circle from the front face to
// the back face (radius = half the thickness), the same everywhere, widest at the middle
// of the thickness, which falls on the USB-C receptacle. The outline is a perfect circle
// (63.9 mm, concentric with the board). The USB-C face sits ~1.4 mm in from the surface (the plug's end stops 2 mm
// short of it), and the opening is only a
// round-ended slot the shape of the receptacle's metal shell, split by the seam so the
// halves clamp it from above and below.
// Inside: the battery and, under it on the floor, the flat BLE antenna. Necklace: a ~10 mm
// metal ring at 12 o'clock lying flat in the seam, through two half-holes in each part.
//
// Frame: board coordinates as seen from the FRONT (x right, y up, origin = board centre,
// from proximity_fear/designs/badge.py); z = 0 at the board's front face, +z toward the
// front. The LEDs, ToF and IR parts are on the front; everything else on the back.
//
// Stack, front to back:
//   front lip (covers the diffuser's outer 1 mm)              z  +3.84 .. +2.84
//   acrylic diffuser, 49.88 mm x 2 mm, resting on the LEDs    z  +2.84 .. +0.84
//   LEDs (0.84 mm); the board's rim stops on the pocket step  z  +0.84 ..  0
//   PCB 51.55 mm x 2.0 mm (measured)                          z   0   .. -2.0
//   back parts; the radio module is the tallest (3.0 mm)      z  -2.0 .. -5.0
//   -- parting line, on the USB-C centreline --              z  -3.63 (widest: -4.43)
//   battery 30 x 38 x 5 mm                                    z  -5.2 .. -10.2
//   antenna 14.25 x 50 x 1.3 mm (with its adhesive), on floor z -10.2 .. -11.5
//   back cup floor                                            z -11.5 .. -12.7
// Total 16.54 mm thick. The battery's JST-side edge is 12.3 mm in from the board's edge:
// clear of the JST header, resting over the plug's wires; its other edge stops just
// short of the button.
//
// Printers: set `printer` (export.sh makes every part for both, into stl/<printer>/).
//   "fuse1": Formlabs Fuse 1 SLS (nylon): ~0.1 mm a side, no supports, any orientation.
//   "x2d":   Bambu X2D FDM: looser fits; front shell front-face down and back cup floor
//            down, with supports (build plate only) under the round edge.
// Every clearance that depends on the printer is a tol(fuse1, x2d) pair below.
//
// part = "front" | "back" | "plunger" | "assembly" | "section"
part = "assembly";
printer = "fuse1";             // "fuse1" (SLS) | "x2d" (FDM)
function tol(fuse1, x2d) = printer == "x2d" ? x2d : fuse1;

$fn = 96;

// ---- Board (measured) and parts the case must clear (board coordinates) -------------
board_d   = 51.25;    // measured (largest diameter of the circle)
board_t   = 2.0;      // measured
tab_w     = 12.0;     // USB-C tab at 6 o'clock
tab_y     = -(55.15 - board_d / 2);   // tab edge: 55.15 mm measured from the far edge (-29.53)
rim_in    = 24.0;     // case bears on the board from this radius out (LEDs end at r 22.6)

usb_proud = 56.25 - 55.15;                // receptacle metal past the board's tab end: 56.25 mm from the far edge (measured)
usb_mouth_y = tab_y - usb_proud;          // receptacle face (-30.63)
usb_mouth_z = -board_t - 1.63;            // its centre height (3.26 mm part, on the back)
jst_box   = [[13.9, -4.35], [23.6, 4.35]];  jst_h = 5.4;  // mouth toward the centre
sw_xy     = [-20.2, 0];   sw_h = 1.5;     // TS-1187A, on the back
mod_box   = [[-7.75, 1.43], [7.75, 23.68]];  mod_h = 3.0;   // E73 module
usb_box   = [[-4.47, usb_mouth_y], [4.47, tab_y + 7.59]];  usb_h = 3.26;

// ---- Diffuser and battery ------------------------------------------------------------
acr_d     = 49.85;    // measured (2026-12-05; was 48.82)
acr_t     = 2.0;
acr_id    = 15.0;
bat       = [30, 38, 5];       // x, y, z (long side along y)
bat_inset = 12.3;             // battery edge to board edge on the JST side (measured)
bat_c     = [board_d / 2 - bat_inset - bat[0] / 2, 0];   // (-1.5, 0)
ant       = [14.25, 50, 1.3];  // flat antenna, long side along y, on the cup floor

// ---- Case ----------------------------------------------------------------------------
clr       = tol(0.1, 0.25);    // radial clearance: board in its bore, diffuser in its pocket
clr_tab   = tol(0.1, 0.2);     // board's USB tab end to the wall (tab_y is measured)
wall_tab  = 0.45;              // thinnest wall left outside the tab pocket (near the board's front face)
lip_t     = 1.0;
lip_cover = 1.0;               // how far the lip overlaps the diffuser edge
spacer_h  = 0.84;              // LED height: the diffuser rests on the LEDs
floor_t   = 1.2;               // back cup floor
wall_cup  = 1.4;               // back cup wall
round_r   = 31.95;             // radius at the widest point: 63.9 mm round, concentric with the
                               // board, so the frame round the PCB is the same width all round
                               // (~6.1 mm). The USB-C face sits ~1.4 mm in from the surface; the measured
                               // tab (55.15 mm) needs this much to keep ~0.5 mm of wall at its corners.
round_cy  = 0;
ant_c     = [0, round_cy];   // antenna centred on the floor; it is flexible, and its ends curve
                             // ~1 mm up the inside of the rounded back (defined after round_cy)

r_in      = board_d / 2 + clr;            // board bore (26.03)
r_acr     = acr_d / 2 + clr;              // diffuser pocket (25.03 on fuse1)
z_front   = spacer_h + acr_t + lip_t;     // +4.0
z_bat     = -board_t - mod_h - 0.2;       // battery top (-5.2)
z_ant     = z_bat - bat[2];               // battery bottom = antenna top (-10.2)
z_floor   = z_ant - ant[2];               // cup floor top (-11.5)
z_back    = z_floor - floor_t;            // -12.7
r_edge    = (z_front - z_back) / 2;       // the edge's half circle (8.27)
z_mid     = (z_front + z_back) / 2;       // widest point of the edge (-4.43)
z_part    = usb_mouth_z;                  // parting line on the USB-C's centreline (-3.63):
                                          // each half holds half the slot, no undercut

// USB-C opening: just the receptacle's metal shell (8.94 x 3.26) plus a hair; the seam
// runs through it, so each half clamps it. A collar fills in round the receptacle's face.
usb_open_w = 8.94 + 0.2;
usb_open_h = 3.26 + 0.2;

// Back cup: tongue that rises into the front shell (locates it), board bearing posts.
fit       = tol(0.1, 0.15);    // radial clearance of the tongue in the shell
tongue_t  = 1.2;
tongue_h  = 1.55;             // up to just under the board's back face
post_ang  = [45, 160, 200, 315];   // clear of the JST, button, USB and battery corners

// Screws: 4 x M2 x 8 socket head (ISO 4762), from the back into M2 heat-set inserts
// (ruthex, D 3.0 mm OD x L 3.0 mm long, d M2) melted into the front shell from its seam
// face. Between the board's bore and the outside, clear of the JST (0 deg),
// ring (90), button (180) and USB-C (270).
ins_ang    = [20, 160, 200, 340];
ins_r      = 28.3;             // from the board centre: ~1.3 mm wall to the bore, ~1.1 mm to the outside at the hole top
ins_hole_d = 2.6;             // ~0.4 under the 3.0 mm knurl: the melt fills round it
ins_len    = 3.0;
ins_extra  = 0.5;              // hole deeper than the insert (melt overflow, screw tip)
scr_len    = 8;                // tip ends at the insert's top; head ~1.5-2 mm below the back
scr_clear  = 2.4;              // M2 clearance through the cup
head_d     = 4.2;              // counterbore for the 3.8 mm head
boss_d     = 6.4;              // screw column inside the cup

// Necklace ring (a solid or jump ring, lying flat in the parting plane at 12 o'clock).
ring_od      = 10.0;           // outside diameter
ring_wire    = 1.2;            // wire thickness (measure yours: 1.0-1.6 typical)
ring_out     = 6.2;            // how far the ring stands out (its inside clears the module)
ring_gap     = tol(0.1, 0.15); // clearance round the wire in its groove
ring_cy      = round_cy + round_r + ring_out - ring_od / 2;   // ring centre (y)

// Button plunger (captive: flange inside the cup, rod up to the button).
pl_hole_d   = tol(3.1, 3.3);   // pin hole in the floor (pin 2.9)
pl_clr      = tol(0.1, 0.2);   // radial: flange in its guide tube
chg_led_xy  = [9.5, -15.5];   // charge LED (red 0603) on the back, under the battery
chg_hole_d  = 2.5;
chg_hole_xy = [chg_led_xy[0], bat_c[1] - bat[1] / 2 - 0.3 - chg_hole_d / 2];   // just past the battery's edge
pl_pin_d    = 2.9;
pl_flange_d = 5.0;
pl_flange_t = 4.0;             // as deep as the guide tube, so the tube guides it straight
pl_proud    = 2.0;             // how far the pin stands out of the back
pl_rod_d    = 2.4;
pl_disc_d   = 4.2;             // flat disc on the rod's end, square on the button (5.1 mm body)
pl_disc_t   = 0.6;
pl_tube_h   = pl_flange_t;     // guide tube around the flange, above the floor

// ---- Outline (plan view) --------------------------------------------------------------
module bore2d() {              // board circle + USB tab, with clearance; convex
  hull() {
    circle(r = r_in);
    translate([-tab_w / 2 - clr, tab_y - clr_tab]) offset(r = 0.5 + clr_tab) offset(delta = -0.5 - clr_tab)   // the board's 0.5 mm corners
      square([tab_w + 2 * clr, 10]);
  }
}
// ---- Pebble: a disc whose edge is a half circle (r_edge) from front face to back face,
// widest (round_r) at mid-thickness. extra > 0 shrinks it evenly (the cup's hollow).
module pebble(extra = 0) {
  translate([0, round_cy]) rotate_extrude($fn = 240) intersection() {
    offset(r = -extra) hull() {
      translate([-5, z_back]) square([5 + round_r - r_edge, z_front - z_back]);
      translate([round_r - r_edge, z_mid]) circle(r = r_edge, $fn = 120);
    }
    translate([0, -50]) square([100, 100]);
  }
}
module body() { pebble(); }
module usb_hole() {            // a slot with round ends, the receptacle's shape plus 0.1 mm,
  hull() for (s = [-1, 1])     // from the bore out through the wall
    translate([s * (usb_open_w - usb_open_h) / 2, tab_y + 0.5, usb_mouth_z])
      rotate([90, 0, 0]) cylinder(d = usb_open_h, h = 10, $fn = 48);
}

// ---- Necklace ring ---------------------------------------------------------------------
module ring_groove() {          // the ring's channel, half in each part (and the wall holes)
  translate([0, ring_cy, z_part]) rotate_extrude($fn = 64)
    translate([(ring_od - ring_wire) / 2, 0]) circle(d = ring_wire + 2 * ring_gap, $fn = 24);
}

// ---- Front shell ----------------------------------------------------------------------
module front_shell() {
  difference() {
    front_shell_body();
    ring_groove();
  }
}
module front_shell_body() {
  difference() {
    intersection() {
      body();
      translate([-50, -50, z_part]) cube([100, 100, 50]);
    }
    // Board bore from the parting line up to the board's front face.
    // Clipped to leave wall_tab outside the tab's corners, where the round edge is closest.
    intersection() {
      translate([0, 0, z_part - 1]) linear_extrude(-z_part + 1) bore2d();
      pebble(extra = wall_tab);
    }
    // Stair from the back: board bore -> diffuser pocket (the board's rim stops on this
    // step) -> lip window. The diffuser goes in from the back, then the board.
    translate([0, 0, -0.01]) cylinder(r = r_acr, h = spacer_h + acr_t + 0.02);
    // In front of the USB-C tab (its shell tabs come through the board).
    translate([-tab_w / 2 - clr - 1, tab_y + 0.3, -0.01])   // stops short of the outside
      cube([tab_w + 2 * clr + 2, -tab_y - 0.3 - rim_in + 1.5, spacer_h + 0.02]);
    translate([0, 0, spacer_h + acr_t - 0.01]) cylinder(r = acr_d / 2 - lip_cover, h = lip_t + 1);
    usb_hole();   // upper half of the USB-C opening
    // Heat-set insert holes, from the seam face up.
    for (a = ins_ang) rotate(a) translate([ins_r, 0, z_part - 0.01])
      cylinder(d = ins_hole_d, h = ins_len + ins_extra + 0.01, $fn = 32);
  }
}

// ---- Back cup -------------------------------------------------------------------------
module back_cup() {
  difference() {
    back_cup_body();
    ring_groove();
  }
}
module back_cup_body() {
  difference() {
    union() {
      difference() {
        intersection() {
          body();
          translate([-50, -50, z_back - 1]) cube([100, 100, z_part - z_back + 1]);
        }
        // Hollow: following the round outside at an even wall.
        intersection() {
          translate([0, 0, wall_cup - floor_t]) pebble(extra = wall_cup);   // floor floor_t thick
          translate([-50, -50, z_floor]) cube([100, 100, 50]);
        }
      }
      // Tongue up into the front shell (locates it); cut away at 12 o'clock so the
      // ring can be pressed into its half-holes past it.
      translate([0, 0, z_part - 0.01]) linear_extrude(tongue_h + 0.01) difference() {
        offset(delta = -fit) bore2d();
        offset(delta = -fit - tongue_t) bore2d();
        translate([-9, 0]) square([18, 40]);   // and clear of the radio module's corners
        translate([-tab_w / 2 - 1.5, -40]) square([tab_w + 3, 40 - 20]);   // USB-C receptacle
      }
      // Ledge joining the tongue to the cup wall (the wall's inner face is outside the
      // tongue), just inside the rim; it stays clear of the battery's corners (r 25.2).
      // Its underside slopes out to the wall at 45 deg, so it prints without supports (a flat
      // shelf over the cavity is a floating cantilever when the cup prints floor-down).
      intersection() {
        union() {
          translate([0, 0, z_part - 1.5]) linear_extrude(1.5 + 0.01) ledge2d(0);
          for (i = [1 : 60])
            translate([0, 0, z_part - 1.5 - i * 0.25]) linear_extrude(0.25 + 0.01) ledge2d(i * 0.25);
        }
        body();
        translate([-50, -50, z_floor]) cube([100, 100, 50]);
      }
      // Screw columns from the back up to the seam, under the inserts.
      intersection() {
        for (a = ins_ang) rotate(a) translate([ins_r, 0, z_back - 1])
          cylinder(d = boss_d, h = z_part - z_back + 1, $fn = 40);
        body();
      }
      // Bearing posts: from the tongue up to the board's back face, pressing the board's
      // rim onto the spacer step.
      for (a = post_ang) rotate(a)
        intersection() {
          translate([0, 0, z_part]) linear_extrude(-board_t - z_part) difference() {
            circle(r = r_in - fit);
            circle(r = rim_in + 0.2);
          }
          translate([0, -2.0, z_part - 1]) cube([40, 4.0, 20]);
        }
      // Battery stops: short ribs just outside the battery on each side.
      for (s = [-1, 1]) {
        translate([bat_c[0] + s * (bat[0] / 2 + 0.3) + (s > 0 ? 0 : -1.2), bat_c[1] - 3, z_floor - 0.01])
          cube([1.2, 6, 3]);   // up to 1.7 mm over the battery's back: stays under the JST
        translate([bat_c[0] - 13, bat_c[1] + s * (bat[1] / 2 + 0.3) + (s > 0 ? 0 : -1.2), z_floor - 0.01])
          cube([5, 1.2, 4]);   // clear of the antenna (x +-7.1)
      }
      // Plunger guide tube around the flange.
      translate([sw_xy[0], sw_xy[1], z_floor - 0.01]) difference() {
        cylinder(d = pl_flange_d + 2 * pl_clr + 1.6, h = pl_tube_h);   // clear of the battery
        translate([0, 0, -1]) cylinder(d = pl_flange_d + 2 * pl_clr, h = pl_tube_h + 2);
      }
    }
    // Charge-light hole: the LED is under the battery, so this shows the glow that
    // leaks out past the battery's edge.
    translate([chg_hole_xy[0], chg_hole_xy[1], z_back - 1]) cylinder(d = chg_hole_d, h = floor_t + 6, $fn = 32);
    // Plunger guide bore, also through the cup's curved wall where the flange reaches it.
    translate([sw_xy[0], sw_xy[1], z_floor]) cylinder(d = pl_flange_d + 2 * pl_clr, h = pl_tube_h + 0.01);
    // Plunger hole through the floor.
    translate([sw_xy[0], sw_xy[1], z_back - 1]) cylinder(d = pl_hole_d, h = floor_t + 2);
    usb_hole();   // lower half of the USB-C opening
    // Screw holes: clearance up through the column, head counterbored from the back so the
    // screw reaches through the insert (head seat at z_part - (scr_len - ins_len)).
    for (a = ins_ang) rotate(a) translate([ins_r, 0, 0]) {
      translate([0, 0, z_back - 1]) cylinder(d = scr_clear, h = z_part - z_back + 2, $fn = 24);
      translate([0, 0, z_back - 5]) cylinder(d = head_d, h = (z_part - (scr_len - ins_len)) - (z_back - 5), $fn = 32);
    }
  }
}

// Ring of the back cup's ledge, its inner edge pulled out by `in` (the 45 deg underside).
module ledge2d(in) {
  difference() {
    offset(delta = 20) bore2d();   // out to the outer wall all round (clipped by body)
    offset(delta = -fit - 0.45 + in) bore2d();
    translate([-tab_w / 2 - 1.5, -40]) square([tab_w + 3, 40 - 20]);   // USB-C
  }
}

// ---- Plunger: pin out through the floor, flange on the floor, rod up to the button ----
module plunger() {
  sw_top = -board_t - sw_h;                       // actuator top (z)
  translate([sw_xy[0], sw_xy[1], 0]) {
    translate([0, 0, z_back - pl_proud]) cylinder(d = pl_pin_d, h = floor_t + pl_proud);
    translate([0, 0, z_floor]) cylinder(d = pl_flange_d, h = pl_flange_t);
    translate([0, 0, z_floor + pl_flange_t]) cylinder(d = pl_rod_d, h = (sw_top - 0.1) - (z_floor + pl_flange_t));
    translate([0, 0, sw_top - 0.1 - pl_disc_t]) cylinder(d = pl_disc_d, h = pl_disc_t);   // flat end on the button
  }
}
module plunger_print() { translate([-sw_xy[0], -sw_xy[1], -z_back + pl_proud]) plunger(); }

// ---- Reference models (preview only) ---------------------------------------------------
// ---- Sensor plug ------------------------------------------------------------------------
// A disc that fills the diffuser's 15 mm centre hole, flush with its front face, with a thin
// flange that tucks under the diffuser (clamped between it and the board, inside the inner
// LED ring). From the board side it is pocketed snugly over each centre part, feet and
// pads included; the ToF, IR LED and IR receiver look out through windows. The ToF and IR
// LED windows flare at sp_flare so nothing enters the ToF's exclusion cones (25 / 29 deg).
// Parts in board coordinates (front view, from the JITX placement): [centre, size, height, window to the front, window flares].
sp_parts = [
  [[0, 0],        [2.4, 4.4],  1.0, 1, 1],    // VL53L4CX ToF, rotated 90 (apertures at y +-1.5)
  [[0, 4.85],     [3.0, 1.5],  1.5, 1, 1],    // IR11-21C IR LED body
  [[0, 4.85],     [4.46, 1.62], 0.4, 0, 0],   // its pads and solder
  [[-4.5, 0],     [5.0, 4.0],  2.5, 1, 0],    // IRM-H638T IR receiver body (rotated 270; 2.5 tall, so straight)
  [[-5.77, 2.95], [0.9, 1.5],  1.0, 0, 0],    // its four leads
  [[-3.23, 2.95], [0.9, 1.5],  1.0, 0, 0],
  [[-5.77, -2.95], [0.9, 1.5], 1.0, 0, 0],
  [[-3.23, -2.95], [0.9, 1.5], 1.0, 0, 0],
  [[1.86, 1.09],  [0.62, 1.5], 0.65, 0, 0],   // ToF 100 nF (0402)
  [[1.3, 2.88],   [1.5, 0.62], 0.65, 0, 0],   // ToF 4.7 uF (0402)
  [[-3.2, -4.95], [0.62, 1.5], 0.65, 0, 0],   // IR receiver 4.7 uF (0402)
  [[-1.0, -4.5],  [0.62, 1.5], 0.5, 0, 0],    // IR receiver 100 ohm (0402)
];
sp_mic     = [4.5, 0];        // the mic's sound port through the board (mic on the back)
sp_mic_d   = 1.6;
sp_clr     = tol(0.1, 0.15);  // snug: each pocket is the part plus this all round
sp_close   = 0.35;            // pockets closer than 2x this merge (no unprintable slivers)
sp_flare   = 30;              // deg from vertical
sp_r       = acr_id / 2 - tol(0.1, 0.15);   // in the diffuser hole
sp_flange_r = 8.2;            // under the diffuser; the inner ring's LEDs start at r 8.4
sp_flange_t = spacer_h - 0.04;    // the diffuser (on the LEDs) holds it down
sp_h       = spacer_h + acr_t;    // flush with the diffuser's front face
sp_dz      = 0.1;             // slice height for the pockets and flares

module sp_rect(c, sz, grow) {
  translate([c[0] - sz[0] / 2 - grow, c[1] - sz[1] / 2 - grow]) square([sz[0] + 2 * grow, sz[1] + 2 * grow]);
}
module sp_void2d(z) {         // what is cut away in the slice from z to z + sp_dz above the board
  offset(r = -sp_close) offset(r = sp_close) union() {
    for (pt = sp_parts) {
      if (z < pt[2]) sp_rect(pt[0], pt[1], sp_clr);
      else if (pt[3] == 1) sp_rect(pt[0], pt[1], sp_clr + pt[4] * (z + sp_dz - pt[2]) * tan(sp_flare));
    }
    translate(sp_mic) circle(d = sp_mic_d, $fn = 24);
  }
}
module sensor_plug() {
  difference() {
    union() {
      cylinder(r = sp_r, h = sp_h, $fn = 120);
      cylinder(r = sp_flange_r, h = sp_flange_t, $fn = 120);
    }
    for (k = [0 : ceil(sp_h / sp_dz) - 1])
      translate([0, 0, k * sp_dz - 0.01]) linear_extrude(sp_dz + 0.02) sp_void2d(k * sp_dz);
  }
}
module sensor_ref() {
  for (pt = sp_parts) color("black") translate([pt[0][0] - pt[1][0] / 2, pt[0][1] - pt[1][1] / 2, 0])
    cube([pt[1][0], pt[1][1], pt[2]]);
}

module board_ref() {
  color("darkgreen") translate([0, 0, -board_t]) linear_extrude(board_t) union() {
    circle(d = board_d);
    translate([-tab_w / 2, tab_y]) square([tab_w, -tab_y]);
  }
  color("silver") translate([usb_box[0][0], usb_box[0][1], -board_t - usb_h])
    cube([usb_box[1][0] - usb_box[0][0], usb_box[1][1] - usb_box[0][1], usb_h]);
  color("white") translate([jst_box[0][0], jst_box[0][1], -board_t - jst_h])
    cube([jst_box[1][0] - jst_box[0][0], jst_box[1][1] - jst_box[0][1], jst_h]);
  color("ivory") translate([15.65 - 4.2, -3, -board_t - 4.6]) cube([4.2 + 3, 6, 4.5]);  // plug
  color("dimgray") translate([sw_xy[0] - 2.55, sw_xy[1] - 2.55, -board_t - sw_h]) cube([5.1, 5.1, sw_h]);
  color("steelblue") translate([mod_box[0][0], mod_box[0][1], -board_t - mod_h])
    cube([mod_box[1][0] - mod_box[0][0], mod_box[1][1] - mod_box[0][1], mod_h]);
  for (ring = [[9.5, 10, 90], [15.5, 16, 62.8], [21.5, 24, 34.5]])
    for (k = [0 : ring[1] - 1]) rotate(ring[2] + 360 * k / ring[1])
      color("gold") translate([ring[0] - 1.1, -1.0, 0]) cube([2.2, 2.0, 0.84]);
  sensor_ref();   // ToF, IR LED, IR receiver and their parts
}
module acrylic_ref() {
  color("white", 0.45) translate([0, 0, spacer_h]) difference() {
    cylinder(d = acr_d, h = acr_t);
    translate([0, 0, -1]) cylinder(d = acr_id, h = acr_t + 2);
  }
}
module ring_ref() {
  color("silver") translate([0, ring_cy, z_part]) rotate_extrude($fn = 64)
    translate([(ring_od - ring_wire) / 2, 0]) circle(d = ring_wire, $fn = 16);
}
module battery_ref() {
  color("silver") translate([bat_c[0] - bat[0] / 2, bat_c[1] - bat[1] / 2, z_ant]) cube(bat);
}
module antenna_ref() {
  color("black") translate([ant_c[0] - ant[0] / 2, ant_c[1] - ant[1] / 2, z_floor]) cube(ant);
}

// ---- Output ----------------------------------------------------------------------------
if (part == "front") translate([0, 0, z_front]) rotate([180, 0, 0]) front_shell();
else if (part == "back") translate([0, 0, -z_back]) back_cup();
else if (part == "plunger") plunger_print();
else if (part == "sensor_plug") translate([0, 0, sp_h]) rotate([180, 0, 0]) sensor_plug();   // front face down
else if (part == "assembly") {
  color("orange", 0.6) front_shell();
  color("darkorange") back_cup();
  color("red") plunger();
  color("dimgray") sensor_plug();
  board_ref(); acrylic_ref(); battery_ref(); antenna_ref(); ring_ref();
}
else if (part == "section") {          // cut along y = 0 (through button, ToF and JST)
  intersection() {
    union() {
      color("orange") front_shell();
      color("darkorange") back_cup();
      color("red") plunger();
  color("dimgray") sensor_plug();
      board_ref(); acrylic_ref(); battery_ref(); antenna_ref(); ring_ref();
    }
    translate([-40, -40, -20]) cube([80, 40, 40]);
  }
}
