-- Bean Applied Sciences R&D -- carrier-001, measured metrics
-- 512x512 RGB PNG, 62088 bytes.
-- sha256 0184a16546f157c2b2538cba6cb6c695c159c16d32cad5ed24587483e695ac07
-- Measured by FFT of angular/radial profiles (Python, 2026-12-17):
--   spiral arms: angular mode 24 dominant at every radius 60..220,
--     harmonic 48 second; arm phase slope 2.00 deg/px of mode phase,
--     i.e. arms twist 0.083 deg/px, 16.7 deg from r=40 to r=240.
--   grid rings at r = 20,39,59,78,97,116,135,154,175,193,212,231
--     (12 rings, spacing 18-21 px).
--   LSB plane: ones fraction 0.5085, no plain text header.
-- Theorems below check the arithmetic of those measurements.
theorem arms_harmonic : 48 = 2 * 24 := by decide
theorem ring_count :
    [20,39,59,78,97,116,135,154,175,193,212,231].length = 12 := by decide
theorem ring_spacing :
    [39-20,59-39,78-59,97-78,116-97,135-116,154-135,175-154,
     193-175,212-193,231-212].all (fun d : Nat => 18 <= d && d <= 21)
    = true := by decide
theorem twist_tenths : 200 * 200 / 24 / 10 = 166 := by decide
theorem pixels : 512 * 512 = 262144 := by decide
