-- Bean Applied Sciences R&D -- Kyber NTT butterfly bounds + Steane syndrome (general, zero imports)
def kyberQ : Nat := 3329
def ctButterfly (a b zeta : Nat) : Nat × Nat :=
  let t := (b * zeta) % kyberQ
  ((a + t) % kyberQ, (a + kyberQ - t) % kyberQ)
theorem ctButterfly_in_bounds (a b zeta : Nat) :
    (ctButterfly a b zeta).1 < kyberQ ∧ (ctButterfly a b zeta).2 < kyberQ :=
  ⟨Nat.mod_lt _ (by decide), Nat.mod_lt _ (by decide)⟩
def steaneSyndrome (i : Fin 7) : Nat := i.val + 1
theorem steaneSyndrome_nonzero (i : Fin 7) : steaneSyndrome i ≠ 0 := by
  unfold steaneSyndrome; omega
theorem steaneSyndrome_injective : Function.Injective steaneSyndrome := by
  intro i j h; unfold steaneSyndrome at h; ext; omega
