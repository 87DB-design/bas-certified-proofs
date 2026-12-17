-- Bean Applied Sciences R&D -- lattice parameters (concrete checks)
theorem kyber_modulus : 3329 % 256 = 1 := by decide
theorem dilithium_modulus : 8380417 % 512 = 1 := by decide
theorem kyber_root : (17^128) % 3329 = 3328 ∧ (17^256) % 3329 = 1 := by decide
