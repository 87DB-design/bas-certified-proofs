-- Bean Applied Sciences R&D -- p-adic Lv.5: Frobenius mod 7, Lubin-Tate polynomial mod 7
theorem frobenius_mod7 : ∀ x : Fin 7, (x.val ^ 7) % 7 = x.val := by decide
theorem lubin_tate_mod7 : ∀ x : Fin 7, (x.val ^ 7 + 7 * x.val) % 7 = x.val := by decide
