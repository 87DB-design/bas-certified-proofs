-- Bean Applied Sciences R&D -- elliptic curve 37a1, concrete
-- E: y^2 + y = x^3 - x. Conductor 37, rank 1, generator (0,0).
-- a_p = p + 1 - #E(F_p) by brute force. No external imports.
def onCurve (p x y : Nat) : Bool :=
  (y * y + y) % p == (x * x * x + (p - 1) * x) % p
def countE (p : Nat) : Nat :=
  ((List.range p).flatMap fun x =>
    (List.range p).filter fun y => onCurve p x y).length + 1
theorem ap_values :
    [2,3,5,7,11,13,17,19,23,29,31].map
      (fun p : Nat => (p + 1 : Int) - (countE p : Int))
    = [-2,-3,-2,-1,-5,-2,0,0,2,6,-4] := by decide
-- generator (0,0) and multiples, exact rationals (num, den) pairs
-- 2P=(1,0), 3P=(-1,-1), 4P=(2,-3): all on E over Q
theorem multiples_on_curve :
    [(0,0),(1,0),(-1,-1),(2,-3)].all
      (fun q : Int × Int => q.2 * q.2 + q.2 == q.1 * q.1 * q.1 - q.1)
    = true := by decide
-- discriminant of [0,0,1,-1,0]: b2=0,b4=-2,b6=1,b8=-1, Delta=37
theorem discriminant :
    -0*0*(-1) - 8*(-2)*(-2)*(-2) - 27*1*1 + 9*0*(-2)*1 = (37 : Int)
    := by decide
