# Badge case (pebble, v3)

OpenSCAD model `badge_case.scad` (parametric; dimensions at the top). STLs in `stl/fuse1/` (Formlabs Fuse 1, SLS) and `stl/x2d/` (Bambu X2D, FDM),
renders in `preview/`.

A perfectly round pebble: a 63.9 mm circle, concentric with the board (the frame round
the PCB is ~6.1 mm wide all round), whose edge is one half circle (r 8.27 mm) from the front face to the back
face, the same all the way round. The seam runs along the USB-C's centreline; the opening
is a round-ended slot the shape of the receptacle's metal shell plus 0.1 mm, half in each
part, so the halves clamp it. The receptacle face (1.1 mm proud of the board) sits ~1.4 mm in
from the surface; a plug's end stops 2 mm short of the face, so it seats. Inside: the
30 x 38 x 5 mm battery and, under it stuck to the floor, the flexible 14.25 x 50 x 1.3 mm BLE
antenna (its ends curve ~1 mm up the inside of the rounded back; its coax loops round the battery to the module). Other openings: the button pin
and the charge-light hole on the back, and two half-holes at 12 o'clock for a ~10 mm necklace ring lying flat in the
seam (standing 6.2 mm out; set `ring_wire` / `ring_od` to your ring).

About 64 mm round, 16.5 mm thick. Two builds from one model, set by `printer`: `fuse1` (SLS nylon, ~0.1 mm a side, no supports, any orientation) and `x2d` (FDM, looser fits; front shell front-face down and back cup floor down with supports under the round edge, plunger pin end down with a brim, sensor plug front face down).

| Part (in each printer folder) | | Notes |
|---|---|---|
| `front.stl` | | Stair from the back: 51.45 mm bore for the 51.25 x 2.0 mm board (USB tab end 55.15 mm from the far edge, the receptacle's metal end 56.25 mm), whose rim stops on a 0.7 mm step at the 50.05 mm diffuser pocket; the 49.85 x 2 mm diffuser rests on the LEDs under the lip (47.85 mm window). Sizes are the Fuse 1 build; the X2D build adds 0.3 mm to the bore and pocket; upper half of the USB-C opening; 4 holes (2.6 mm, 3.5 mm deep) in the seam face for M2 heat-set inserts. |
| `back.stl` | | Cup holding the antenna (floor) and battery (ribs); tongue that locates it in the front shell; 4 screw columns (M2 clearance, heads counterbored from the back); 4 posts that press the board's rim onto the step; lower half of the USB-C opening; guide tube and hole for the plunger. A 2.5 mm hole next to the USB end shows the red charge LED's glow: the LED is under the battery, so the light that leaks past the battery's edge shows through it (`chg_hole_xy`). |
| `plunger.stl` | | Captive button pin: pin 1 mm proud of the back, a 4 mm tall head that fills its 4 mm guide tube (so it slides straight), rod up to the button. |
| `sensor_plug.stl` | | Fills the diffuser's 15 mm centre hole, flush with its front; a 0.8 mm flange (16.4 mm) tucks under the diffuser inside the inner LED ring and is held by it. Pocketed snugly (+0.1 mm) from the board side over the ToF, IR LED, IR receiver, their feet/pads and the four 0402 parts beside them; windows for the three sensors (the ToF and IR LED windows flare 30 deg, clear of the ToF's exclusion cones) and a 1.6 mm hole over the mic port. |

Stack (z = 0 at the board's front face): lip +3.84..+2.84, diffuser +2.84..+0.84 (on the LEDs),
board 0..-2, back parts to -5.0 (the radio module is the tallest), parting line -3.63 (widest -4.43),
battery -5.2..-10.2, antenna -10.2..-11.5, floor to -12.7.

Assembly (all from the back): sensor plug onto the board's centre parts (or into the diffuser's hole), diffuser into the front shell, board face-down onto it;
antenna stuck to the cup floor (long side toward the USB), coax round the battery to the
module; battery plugged into the JST and laid on the antenna between its ribs; plunger into
its tube from the inside; ring laid through its half-holes; cup onto the shell, 4 x M2 x 8 socket-head screws from the back.

Hardware: 4 ruthex M2 heat-set inserts (D 3.0 mm OD, L 3.0 mm long) and 4 M2 x 8
socket-head screws (ISO 4762). Melt the inserts into the front shell's seam face with a
soldering iron (ruthex tip, or ~220 C for PLA / ~245 C for PETG / ~260 C for SLS nylon (PA12)) before fitting the
board; press them flush and let them cool. The inserts sit at 20, 160, 200 and 340 degrees
(0 = toward the JST), 28.3 mm from the board's centre.

Re-export after every change (both printers, all parts, about 5 s):

    ./export.sh

Fit values to tune after a test print; each printer-dependent one is a `tol(fuse1, x2d)` pair in the model, e.g. `clr = tol(0.1, 0.25)`: `clr` (radial, board and diffuser, 0.1), `clr_tab`
(USB tab end, 0.1; `wall_tab` 0.45 keeps the wall at the tab corners), `fit` (tongue, 0.1), `pl_clr` (plunger head in its tube, 0.1), `ins_hole_d` (2.6) / `scr_clear` / `head_d`, `ring_gap`, `pl_hole_d` /
`pl_pin_d`, `sp_clr` (sensor plug pockets, 0.1), `usb_open_w` / `usb_open_h`; shape: `round_r`, `round_cy`; antenna `ant` / `ant_c`.
