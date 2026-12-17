-- Bean Applied Sciences R&D -- wave energy, concrete
def waveEnergy (q p : Int) : Int := q*q + p*p
theorem energy_example : waveEnergy 3 4 = 25 := by decide
theorem dispersion_example : 10*10 = 2*2 * (3*3 + 4*4 + 0*0) := by decide
