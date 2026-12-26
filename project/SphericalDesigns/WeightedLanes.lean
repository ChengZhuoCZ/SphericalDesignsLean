import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic
namespace SphericalDesigns.Polar
open Finset Real
noncomputable section
/-- With one common Christoffel cap K on each active polygon, the square
of the weighted sum over degrees costs exactly (sum of populations)^2,
not an additional number of rings. -/
theorem lane_aggregate{I J:Type*}[Fintype I](s:Finset J)(p:I→ℕ)(f:I→J→ℂ){K:ℝ}
 (one:∀i,∑j∈s,‖f i j‖^2≤K):
 (∑j∈s,‖∑i,(p i:ℂ)*f i j‖^2)≤((∑i,p i:ℕ):ℝ)^2*K:=by
 let n:ℝ:=∑i,(p i:ℝ)
 have hn:0≤n:=sum_nonneg (fun i _=>Nat.cast_nonneg (p i))
 have eq:((∑i,p i:ℕ):ℝ)=n:=by push_cast;rfl
 rw[eq]
 have atj(j:J):‖∑i,(p i:ℂ)*f i j‖^2≤n*(∑i,(p i:ℝ)*‖f i j‖^2):=by
  have tri:=norm_sum_le (s:=univ) (fun i=>(p i:ℂ)*f i j)
  simp only[norm_mul,Complex.norm_natCast] at tri
  apply (pow_le_pow_left₀ (norm_nonneg _) tri 2).trans
  apply sum_sq_le_sum_mul_sum_of_sq_eq_mul (f:=fun i=>(p i:ℝ)) (g:=fun i=>(p i:ℝ)*‖f i j‖^2) univ
  · intro i _;positivity
  · intro i _;positivity
  · intro i _;ring
 calc
  _ ≤ ∑j∈s,n*(∑i,(p i:ℝ)*‖f i j‖^2) := sum_le_sum fun j _=>atj j
  _ = n*(∑i,(p i:ℝ)*(∑j∈s,‖f i j‖^2)) := by rw[←mul_sum,sum_comm];simp_rw[mul_sum]
  _ ≤ n*(∑i,(p i:ℝ)*K) := by gcongr with i;exact one i
  _ = _ := by rw[←sum_mul];change n*(n*K)=_;ring
#print axioms lane_aggregate
end
end SphericalDesigns.Polar
