-- Bean Applied Sciences R&D -- lattice Lv.3: Falcon modulus, corrected negacyclic root
-- Correction to scaffold draft: 11^12 mod 12289 = 10302, not -1. Root used here: 49.
theorem falcon_modulus : 12289 % 1024 = 1 := by decide
set_option exponentiation.threshold 2048 in
set_option maxRecDepth 8192 in
theorem falcon_root_corrected : (49 ^ 512) % 12289 = 12288 ∧ (49 ^ 1024) % 12289 = 1 := by decide
theorem kyber_sizes : 32 * 8 = 256 ∧ 2 * 32 = 64 := by decide
