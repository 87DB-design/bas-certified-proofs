-- The musical scale is a DNA -- checked, not just pictured.
-- Notes as pitch classes mod 12: C=0, D=2, E=4, F=5, G=7, A=9, B=11.
-- Major step pattern W W H W W W H; natural minor W H W W H W W.
def majorSteps : List Nat := [2, 2, 1, 2, 2, 2, 1]
def minorSteps : List Nat := [2, 1, 2, 2, 1, 2, 2]

-- Both coils close after exactly one octave.
theorem major_closes : majorSteps.sum = 12 := by decide
theorem minor_closes : minorSteps.sum = 12 := by decide

-- Minor is the same coil read from the sixth degree:
-- rotate the major pattern by five steps and minor appears.
theorem minor_is_rotation :
    majorSteps.drop 5 ++ majorSteps.take 5 = minorSteps := by decide

-- The mirror of the Secret Pattern card: r(x) = (4 - x) mod 12.
def r (x : Nat) : Nat := (4 + 12 - x % 12) % 12

-- The mirror fixes D (2) and A-flat (8): the axis of the star.
theorem mirror_axis : r 2 = 2 ∧ r 8 = 8 := by decide

-- The diatonic set is invariant under the mirror: same seven notes.
theorem diatonic_invariant :
    [0, 2, 4, 5, 7, 9, 11].map r = [4, 2, 0, 11, 9, 7, 5] := by decide

-- But the tonic triad flips side: C major {0,4,7} -> A minor {9,0,4}.
theorem major_to_minor :
    [0, 4, 7].map r = [4, 0, 9] := by decide

-- Strand pairing: every pitch class pairs with its complement to 12,
-- interval inversion, the way bases pair across the double helix.
theorem complement_pairs :
    (List.range 12).all (fun x => (x + (12 - x) % 12) % 12 = 0) = true := by
  decide
