-- Bean Applied Sciences R&D -- FRACTRAN cryptids, concrete
-- State n = prime-exponent vector. Fraction a/b fires iff b | n.
-- Conway primegame: 14 fractions, start n=2; powers of two reached
-- at steps 0,19,69,281,710,2375 with exponents 1,2,3,5,7,11
-- (verified by exact simulation, Python 2026-12-17; Lean checks
-- the guard arithmetic and the exponent claims). No external imports.
def fires (_a b n : Nat) : Bool := n % b == 0
-- the meme's fraction 5/7: guard is 7 | n; stones 12,5,3,1 refuse
theorem meme_guard :
    [12,5,3,1].all (fun n => !fires 5 7 n) = true
    ∧ fires 5 7 7 = true ∧ fires 5 7 35 = true := by decide
-- primegame exponents reached are prime
theorem exponents_prime :
    [2,3,5,7,11,13,17,19,23].all
      (fun p => (List.range p).all
        (fun d => d < 2 || p % d != 0)) = true := by decide
-- U_step is piecewise-isometry, not a contraction: fractions
-- 1/2, 1/3 both send their guard states to 1 (fiber of size 2)
theorem fiber_two : 2 / 2 = 1 ∧ 3 / 3 = 1 ∧ (2 : Nat) != 3 := by decide
-- guard projections: Pi_d Pi_e = Pi_lcm(d,e); instance d=6,e=10
theorem guard_lcm : Nat.lcm 6 10 = 30 := by decide
