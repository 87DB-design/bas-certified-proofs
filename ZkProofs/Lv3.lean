-- Bean Applied Sciences R&D -- ZK Lv.3: curve parameter arithmetic, KZG factor identity over Nat
theorem bls12_params : 381 * 12 = 4572 := by decide
theorem kzg_proof_size : 48 * 8 = 384 := by decide
theorem difference_of_squares (x z : Nat) (h : z ≤ x) : x ^ 2 - z ^ 2 = (x - z) * (x + z) := by
  obtain ⟨k, rfl⟩ := Nat.le.dest h
  have e : (z + k) ^ 2 = z ^ 2 + k * (z + k + z) := by
    rw [Nat.pow_two, Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_add, Nat.mul_add]
    rw [Nat.mul_comm z k]; omega
  rw [e, Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]
