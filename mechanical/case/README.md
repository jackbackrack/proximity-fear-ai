# Badge case (pebble, v3)

OpenSCAD model `badge_case.scad` (parametric; dimensions at the top). STLs in `stl/`,
renders in `preview/`.

A perfectly round pebble: a 63.2 mm circle, concentric with the board (the frame round
the PCB is ~5.8 mm wide all round), whose edge is one half circle (r 8.27 mm) from the front face to the back
face, the same all the way round. The seam runs along the USB-C's centreline; the opening
is a round-ended slot the shape of the receptacle's metal shell plus 0.1 mm, half in each
part, so the halves clamp it. The receptacle face (1 mm proud of the board) sits ~1.4 mm in
from the surface; a plug's end stops 2 mm short of the face, so it seats. Inside: the
30 x 38 x 5 mm battery and, under it stuck to the floor, the flexible 14.25 x 50 x 1.3 mm BLE
antenna (its ends curve ~1 mm up the inside of the rounded back; its coax loops round the battery to the module). Other openings: the button pin
and the charge-light hole on the back, and two half-holes at 12 o'clock for a ~10 mm necklace ring lying flat in the
seam (standing 6.2 mm out; set `ring_wire` / `ring_od` to your ring).

About 63 mm round, 16.5 mm thick.

| Part | Print orientation | Notes |
|---|---|---|
| `stl/front.stl` | front face down, supports (build plate only) under the round edge | Stair from the back: 52.05 mm bore for the 51.55 x 2.0 mm board, whose rim stops on a step at the 50.38 mm diffuser pocket; the 49.88 x 2 mm diffuser rests on the LEDs under the lip (47.9 mm window); upper half of the USB-C opening; 4 holes (2.6 mm, 3.5 mm deep) in the seam face for M2 heat-set inserts. |
| `stl/back.stl` | floor down, supports under the round edge | Cup holding the antenna (floor) and battery (ribs); tongue that locates it in the front shell; 4 screw columns (M2 clearance, heads counterbored from the back); 4 posts that press the board's rim onto the step; lower half of the USB-C opening; guide tube and hole for the plunger. A 2.5 mm hole next to the USB end shows the red charge LED's glow: the LED is under the battery, so the light that leaks past the battery's edge shows through it (`chg_hole_xy`). |
| `stl/plunger.stl` | pin end down, with a brim | Captive button pin: pin 1 mm proud of the back, flange inside the cup, rod up to the button. |
| `stl/sensor_plug.stl` | front face down (no supports) | Fills the diffuser's 15 mm centre hole, flush with its front; a 0.8 mm flange (16.4 mm) tucks under the diffuser inside the inner LED ring and is held by it. Pocketed snugly (+0.1 mm) from the board side over the ToF, IR LED, IR receiver, their feet/pads and the four 0402 parts beside them; windows for the three sensors (the ToF and IR LED windows flare 30 deg, clear of the ToF's exclusion cones) and a 1.6 mm hole over the mic port. |

Stack (z = 0 at the board's front face): lip +3.84..+2.84, diffuser +2.84..+0.84 (on the LEDs),
board 0..-2, back parts to -5.0 (the radio module is the tallest), parting line -3.63 (widest -4.43),
battery -5.2..-10.2, antenna -10.2..-11.5, floor to -12.7.

Assembly (all from the back): sensor plug onto the board's centre parts (or into the diffuser's hole), diffuser into the front shell, board face-down onto it;
antenna stuck to the cup floor (long side toward the USB), coax round the battery to the
module; battery plugged into the JST and laid on the antenna between its ribs; plunger into
its tube from the inside; ring laid through its half-holes; cup onto the shell, 4 x M2 x 8 socket-head screws from the back.

Hardware: 4 ruthex M2 heat-set inserts (D 3.0 mm OD, L 3.0 mm long) and 4 M2 x 8
socket-head screws (ISO 4762). Melt the inserts into the front shell's seam face with a
soldering iron (ruthex tip, or ~220 C for PLA / ~245 C for PETG) before fitting the
board; press them flush and let them cool. The inserts sit at 20, 160, 200 and 340 degrees
(0 = toward the JST), 28.3 mm from the board's centre.

Re-export after editing:

    O=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
    for p in front back plunger sensor_plug; do $O --backend=manifold -o stl/$p.stl -D "part=\"$p\"" badge_case.scad; done

Fit values to tune after a test print: `clr` (radial, board and diffuser, 0.25), `clr_tab`
(USB tab end, 0.6; `wall_tab` 0.45 keeps the wall at the tab corners), `fit` (tongue, 0.15), `ins_hole_d` (2.6) / `scr_clear` / `head_d`, `ring_gap`, `pl_hole_d` /
`pl_pin_d`, `sp_clr` (sensor plug pockets, 0.1), `usb_open_w` / `usb_open_h`; shape: `round_r`, `round_cy`; antenna `ant` / `ant_c`.
