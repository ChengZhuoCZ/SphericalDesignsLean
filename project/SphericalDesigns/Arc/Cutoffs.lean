import SphericalDesigns.Arc.Limits

/-! Rational lower bounds for sinc. The Taylor remainder is validated
independently of any transcendental function evaluation. -/
namespace SphericalDesigns.Construction.Arc
open SphereCert.Support Finset Real

def cQ (d : ℕ) := (5935/1000:ℚ)*(d+3/4)
def aQ (d : ℕ) := (1001/1000:ℚ)*cQ d/1000
def sQ (d : ℕ) := ((limits d).sinc:ℚ)/10^12
def DQ (d : ℕ) := if d = 21 then (11/2:ℚ) else 2
def series (d : ℕ) := ∑ k ∈ range 32,
    (aQ d)^k/(Nat.factorial k:ℚ)*((trigSigns k).1:ℚ)
def cutoff (d : ℕ) :=
  0 < (limits d).lo ∧ (limits d).lo ≤ (limits d).hi ∧
  0 < sQ d ∧ sQ d*aQ d ≤ series d - 1/10^15 ∧
  (21 ≤ d → ((limits d).lo:ℚ)-1 < 2961/1000*cQ d*sQ d-DQ d ∧
    2974/1000*cQ d+DQ d < ((limits d).hi:ℚ)+1)

instance (d : ℕ) : Decidable (cutoff d) := by unfold cutoff;infer_instance
set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem cutoffs : ∀ d : Fin 304, cutoff d.val := by decide +kernel

end SphericalDesigns.Construction.Arc

