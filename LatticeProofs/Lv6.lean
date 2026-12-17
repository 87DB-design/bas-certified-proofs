-- Bean Applied Sciences R&D -- lattice Lv.6: hybrid X25519 + ML-KEM-768 wire lengths
theorem hybrid_transcript_len : 32 + 32 + 1088 + 32 + 1184 + 32 = 2400 := by decide
theorem hybrid_encap_len : 32 + 1088 = 1120 := by decide
