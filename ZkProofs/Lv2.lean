-- Bean Applied Sciences R&D -- ZK Lv.2: Plonkish degree / Schwartz-Zippel arithmetic
theorem quotient_degree : (5 - 1) * 2 ^ 20 = 4194304 := by decide
theorem schwartz_zippel_bits : 254 - 22 = 232 ∧ 232 ≥ 128 := by decide
theorem gate_identity_nat (a b : Nat) : a + b = b + a := Nat.add_comm a b
