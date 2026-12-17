-- Bean Applied Sciences R&D -- p-adic Lv.3 corrected Witt carry
theorem witt_carry_corrected : (((2 + 3)^7 - 2^7 - 3^7) / 7) % 7 = 1 := by decide
theorem squares_mod7 : ∀ x : Fin 7, (x.val ^ 2) % 7 ≠ 3 := by decide
