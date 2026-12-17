-- Bean Applied Sciences R&D -- transversality channel T(w), exact
-- kappa: u, k in F3^2 (first four trits, or carried directly).
-- T = bottom if Eval undefined; false if u or k = 0; else u.k = 0 mod 3.
-- L = det(u,k) = 0 on the same terms. Zero imports, kernel decide.
abbrev V := Fin 3 × Fin 3
def dot (u k : V) : Fin 3 := u.1 * k.1 + u.2 * k.2
def det (u k : V) : Fin 3 := u.1 * k.2 - u.2 * k.1
def T (u k : V) : Bool := u != (0,0) && k != (0,0) && dot u k == 0
def L (u k : V) : Bool := u != (0,0) && k != (0,0) && det u k == 0
def vecs : List V := [(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,0),(2,1),(2,2)]
-- no pair is both transverse and longitudinal (all 81 pairs)
theorem never_both : vecs.all fun u => vecs.all fun k =>
    !(T u k && L u k) = true := by decide
-- each nonzero u has exactly 2 transverse k, and 2 longitudinal k
theorem count_T : vecs.all fun u =>
    (vecs.filter fun k => T u k).length == (if u == (0,0) then 0 else 2)
    = true := by decide
theorem count_L : vecs.all fun u =>
    (vecs.filter fun k => L u k).length == (if u == (0,0) then 0 else 2)
    = true := by decide
-- GL(2,3) has 48 elements; Stab_T = 16, Stab_L = 48
def mats : List (Fin 3 × Fin 3 × Fin 3 × Fin 3) :=
  (List.range 81).map fun n =>
    (⟨n / 27 % 3, by omega⟩, ⟨n / 9 % 3, by omega⟩,
     ⟨n / 3 % 3, by omega⟩, ⟨n % 3, by omega⟩)
def apply (m : Fin 3 × Fin 3 × Fin 3 × Fin 3) (u : V) : V :=
  (m.1 * u.1 + m.2.1 * u.2, m.2.2.1 * u.1 + m.2.2.2 * u.2)
def invertible (m : Fin 3 × Fin 3 × Fin 3 × Fin 3) : Bool :=
  m.1 * m.2.2.2 - m.2.1 * m.2.2.1 != 0
theorem gl_count : (mats.filter invertible).length = 48 := by decide
theorem stab_T : (mats.filter fun m => invertible m &&
    vecs.all fun u => vecs.all fun k =>
      T (apply m u) (apply m k) == T u k).length = 16 := by decide
theorem stab_L : (mats.filter fun m => invertible m &&
    vecs.all fun u => vecs.all fun k =>
      L (apply m u) (apply m k) == L u k).length = 48 := by decide
