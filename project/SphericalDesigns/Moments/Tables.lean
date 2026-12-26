import SphericalDesigns.Moments.T0
import SphericalDesigns.Moments.T1
import SphericalDesigns.Moments.T2
import SphericalDesigns.Moments.T3
import SphericalDesigns.Moments.Target

/-! The four integral matrices used in the proof and their row-wise
integer encoding. The error bound is unconditional. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure Bessel Transition
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 24576

def tables : Family := ![T0.batches,T1.batches,T2.batches,T3.batches]

theorem pieces (r : Fin 4) : Pieces r (tables r) := by
  fin_cases r
  · exact T0.verified
  · exact T1.verified
  · exact T2.verified
  · exact T3.verified

theorem integrals (r : Fin 4) (e : Bool) {i j : ℕ} (h : col i j ≤ 2160) :
    |decode (component r (join (tables r)) e i j)-exactPart (τ r) e i (col i j)| ≤ 2/10^32 :=
  (pieces r).precision e h

theorem targets (r : Fin 4) (m : ℕ) {i j : ℕ} (h : col i j ≤ 2160) :
    |rescale m (rhs tables r m i j) - targetMatrix r m i (col i j)| ≤ 1/10^32 :=
  rhs_precision pieces r m h

end
end SphericalDesigns.Construction.Moments
