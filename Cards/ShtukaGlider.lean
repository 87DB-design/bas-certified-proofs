-- Bean Applied Sciences R&D -- shtuka-glider, concrete scope
-- Poster claim "CONJECTURE PROVEN" is NOT established: no ATG
-- deformation invariance is proved here or in QEF. What is true:
-- the Life glider is a period-4 spaceship translating (1,1),
-- population 5 constant. GF(729) glider-native circuit: OPEN.
-- Cells as (x,y) lists; Life step B3/S23 by neighbor counts.
def nbrs (c : Int × Int) : List (Int × Int) :=
  [(c.1-1,c.2-1),(c.1,c.2-1),(c.1+1,c.2-1),(c.1-1,c.2),
   (c.1+1,c.2),(c.1-1,c.2+1),(c.1,c.2+1),(c.1+1,c.2+1)]
def count (p : Int × Int) (cells : List (Int × Int)) : Nat :=
  (cells.flatMap nbrs).count p
def step (cells : List (Int × Int)) : List (Int × Int) :=
  ((cells.flatMap nbrs).eraseDups).filter fun p =>
    count p cells == 3 || (count p cells == 2 && cells.contains p)
def glider : List (Int × Int) := [(1,0),(2,1),(0,2),(1,2),(2,2)]
def sameSet (a b : List (Int × Int)) : Bool :=
  a.length == b.length && a.all (fun p => b.contains p)
theorem pop_constant :
    [glider, step glider, step (step glider),
     step (step (step glider))].all (fun c => c.length == 5)
    = true := by decide
theorem period4_translate :
    sameSet (step (step (step (step glider))))
      (glider.map fun p => (p.1 + 1, p.2 + 1)) = true := by decide
theorem not_period1 : sameSet (step glider) glider = false := by decide
