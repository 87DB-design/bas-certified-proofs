-- Bean Applied Sciences R&D -- Goedel numbering poster, checked
-- Kurt Goedel (1906-1978), incompleteness 1931. Poster example:
-- 2^5 * 3^4 * 5^2 * 7^1 = 453600, exponents recover (5,4,2,1)
-- by unique factorization. Same exponent-vector idea as the
-- FRACTRAN dictionary card: state = prime-exponent vector.
-- Theorems themselves identified, not reproved here.
theorem poster_example : 2^5 * 3^4 * 5^2 * 7^1 = 453600 := by decide
theorem decode_453600 :
    453600 / 32 = 14175 ∧ 14175 / 81 = 175
    ∧ 175 / 25 = 7 ∧ 7 / 7 = 1 := by decide
theorem years : 1978 - 1906 = 72 ∧ 1931 - 1906 = 25 := by decide
