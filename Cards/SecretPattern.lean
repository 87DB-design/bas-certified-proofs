-- Bean Applied Sciences R&D -- Secret Pattern of Music, checked
-- Aureo Puerta Carreno (2017): 12 notes wound on hexagon star,
-- mirror axis D/Ab. Algebra: reflection r(x) = (4 - x) mod 12
-- fixes D=2 and Ab=8, swaps fifths (+7) with fourths (+5),
-- sends major triads to minor twins. Verified by decide.
def r (x : Nat) : Nat := (4 + 12 - x % 12) % 12
theorem axis_fixed : r 2 = 2 ∧ r 8 = 8 := by decide
theorem c_major_to_a_minor :
    [r 0, r 4, r 7].all (fun x => [9,0,4].contains x) = true := by decide
theorem g_major_to_d_minor :
    [r 7, r 11, r 2].all (fun x => [2,5,9].contains x) = true := by decide
theorem b_dim_self_mirror :
    [r 11, r 2, r 5].all (fun x => [11,2,5].contains x) = true := by decide
theorem fifths_to_fourths :
    (List.range 12).all (fun x => r ((x + 7) % 12) == (r x + 5) % 12)
    = true := by decide
