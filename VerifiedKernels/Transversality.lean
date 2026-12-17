-- Bean Applied Sciences R&D -- transversality channel T(w), concrete
def dot3 (k w : Int × Int × Int) : Int := k.1*w.1 + k.2.1*w.2.1 + k.2.2*w.2.2
theorem transverse_example : dot3 (3,4,0) (-4,3,7) = 0 := by decide
theorem nontransverse_example : dot3 (1,2,3) (4,5,6) = 32 := by decide
