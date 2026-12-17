-- Bean Applied Sciences R&D -- lattice Lv.2: SIS / Ring-LWE / ML-DSA parameter arithmetic
theorem sis_dimension : 6144 > 256 * 23 := by decide
theorem rlwe_noise : 2 * 256 * 1 ^ 2 = 512 ∧ 512 < 3329 / 4 := by decide
theorem mldsa_bound : 2 ^ 17 - 39 * 2 = 130994 := by decide
