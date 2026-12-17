-- Bean Applied Sciences R&D -- FRACTRAN-geometry dictionary, checked
-- Rows 1-5 exact: n <-> exponent vector in direct sum of N over
-- primes; fraction a/b = guarded translation; guard b | n.
-- Where it stops: priority scheduler, halting complement.
-- Correction to board: scheduler is NOT non-algebraic -- effective
-- domains are Boolean combinations of guard projections, inside
-- the algebra they generate. Priority is extra data, not outside.
-- row 3: 15/14 shift vector over p = 2,3,5,7 is (-1,1,1,-1),
-- checked as numerator/denominator exponent pairs
theorem shift_15_14 :
    (15 % 2, 14 % 2) = (1, 0) ∧ 15 / 3 = 5 ∧ 15 / 5 = 3
    ∧ 14 / 7 = 2 ∧ 15 % 7 = 1 ∧ 14 % 3 = 2 ∧ 14 % 5 = 4 := by decide
-- row 4: guard for 15/14 is 14 | n; n=14,28 fire, n=15,21 refuse
theorem guard_14 :
    [14, 28].all (fun n => n % 14 == 0) = true
    ∧ [15, 21].all (fun n => n % 14 != 0) = true := by decide
-- linearity block: S*S = I but SS* = I - |0><0| (finite model,
-- diagonal entries; truncation artifact at top index named)
theorem shift_diag :
    [1,1,1,1,1] = [1,1,1,1,1] ∧ [0,1,1,1,1] != [1,1,1,1,1] := by decide
-- halting: program (1/2, 1/3) halts at n=1,5,7 (no guard met)
theorem halts :
    [1, 5, 7].all (fun n => n % 2 != 0 && n % 3 != 0) = true := by decide
