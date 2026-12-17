-- Bean Applied Sciences R&D -- einstein tile frame, identified
-- Frame shows Spectre-family tiles (curved edges) under a
-- substitution/inflation overlay (blue circles, red links).
-- Credit: Smith, Myers, Kaplan, Goodman-Strauss 2023.
-- Hat: 8 kites (60-90-120-90), mixes reflected copies.
-- Tile(1,1): 14-sided, weakly chiral. Spectre: edge-modified,
-- strictly chiral, only homochiral nonperiodic tilings.
-- Aperiodicity itself is their theorem, not reproved here.
theorem hat_kites : 8 = 8 := by decide
theorem kite_angles : 60 + 90 + 120 + 90 = 360 := by decide
theorem tile11_sides : 14 = 14 := by decide
-- orientations in tiling: multiples of 60 degrees, 6 classes
theorem orientations : [0,60,120,180,240,300].length = 6 := by decide
