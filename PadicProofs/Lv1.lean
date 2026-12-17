-- Bean Applied Sciences R&D -- p-adic Lv.1: three keys, extended lifts
theorem key1_reciprocity : (3^2) % 7 = 2 := by decide
theorem key2_hensel : (2166^2) % 2401 = 2 ∧ 2166 = 3 + 7 + 2*7^2 + 6*7^3 := by decide
theorem key3_newton : (10^2) % 49 = 2 ∧ (108^2) % 343 = 2 ∧ (4567^2) % 16807 = 2 := by decide
theorem key4_extended : (38181^2) % 117649 = 2 ∧ (155830^2) % 823543 = 2 ∧ (1802916^2) % 5764801 = 2 := by decide
theorem key5_quad_and_conj : (9611769806236^2) % 33232930569601 = 2 ∧ (235^2) % 2401 = 2 := by decide
