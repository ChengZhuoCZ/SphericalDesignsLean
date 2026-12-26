import SphericalDesigns.Grid
import Mathlib.Algebra.Order.Round

open scoped BigOperators
namespace SphericalDesigns.Construction
noncomputable section

/-- Nearest integer of prescribed parity; ties are taken towards +∞. -/
def parityNear (a:ℝ) (b:ℤ) : ℤ := 2*⌊(a-b)/2+1/2⌋+b

lemma parityNear_range (a:ℝ) (b:ℤ) : |(parityNear a b:ℝ)-a|≤1 := by
  have hl := Int.floor_le ((a-b)/2+1/2:ℝ)
  have hu := Int.lt_floor_add_one ((a-b)/2+1/2:ℝ)
  simp only [parityNear,Int.cast_add,Int.cast_mul,Int.cast_ofNat]
  rw [abs_le];constructor <;> linarith

lemma parityNear_mod (a:ℝ) (b:ℤ) : (parityNear a b)%2=b%2 := by
  simp [parityNear,Int.add_emod]

/-- Real target aL and the nearest odd M, including the manuscript's
explicit uniform parameter-window width 1/1000. -/
theorem ratio_window (α:ℝ) (L:ℕ) (hl:1000≤L) :
    |((parityNear (α*L) 1:ℤ):ℝ)/L-α| ≤ 1/1000 := by
  have h:=parityNear_range (α*L) 1
  have hL : (1000:ℝ)≤L := by exact_mod_cast hl
  have hpos : (0:ℝ)<L := by linarith
  rw [show ((parityNear (α*L) 1:ℤ):ℝ)/L-α=(((parityNear (α*L) 1:ℤ):ℝ)-α*L)/L by field_simp]
  rw [abs_div,abs_of_pos hpos]
  apply (div_le_iff₀ hpos).mpr;linarith

lemma mass_residual_difference {M₀ M₁ W₀ W₁ A B:ℝ}
    (h₀:|M₀-W₀|≤A) (h₁:|M₁-W₁|≤B) : |(M₁-M₀)-(W₁-W₀)|≤A+B := by
  rw [show (M₁-M₀)-(W₁-W₀)=(M₁-W₁)-(M₀-W₀) by ring]
  exact (abs_sub _ _).trans (by linarith)

/-- The two unbalanced integer ring populations at the only possible odd
interior group have exactly the indicated mass, displacement, and variance.
No omitted 1/m term corrupts the degree-one and degree-two latitude equations. -/
theorem oddPairMoments (q:ℕ) (hq:0<q) (z s:ℝ) :
  let p := Real.sqrt (((q:ℝ)+1)/q)
  let m : ℝ := 2*q+1
  ((q:ℝ)+1)*(z-s/p)+q*(z+p*s)=m*z ∧
  ((q:ℝ)+1)*(z-s/p)^2+q*(z+p*s)^2=m*(z^2+s^2) := by
  dsimp only
  let p := Real.sqrt (((q:ℝ)+1)/q)
  have hq' : (0:ℝ)<q := by exact_mod_cast hq
  have hp : 0<p := by dsimp [p];positivity
  have hs : p^2*q=(q:ℝ)+1 := by dsimp [p];rw [Real.sq_sqrt (by positivity),div_mul_cancel₀ _ hq'.ne']
  change ((q:ℝ)+1)*(z-s/p)+q*(z+p*s) = (2*q+1)*z ∧
    ((q:ℝ)+1)*(z-s/p)^2+q*(z+p*s)^2=(2*q+1)*(z^2+s^2)
  have hr : ((q:ℝ)+1)/p=q*p := (div_eq_iff hp.ne').mpr (by linear_combination -hs)
  have hrr : ((q:ℝ)+1)/p^2=q := (div_eq_iff (pow_ne_zero 2 hp.ne')).mpr (by linear_combination -hs)
  constructor
  · linear_combination -s*hr
  · linear_combination -2*z*s*hr+s^2*hrr+s^2*hs

end
end SphericalDesigns.Construction
