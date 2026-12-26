import SphericalDesigns.EndpointSeriesInverse
import Mathlib.Analysis.Matrix
namespace SphericalDesigns.Construction.EndpointMatrix
open Finset Matrix
noncomputable section
set_option maxHeartbeats 1500000
variable {ι:Type*} [Fintype ι] [DecidableEq ι]
abbrev M (ι:Type*):=Matrix ι ι ℝ
def op (A:M ι):(ι→ℝ)→L[ℝ](ι→ℝ):=A.mulVecLin.toContinuousLinearMap
lemma op_eval (A:M ι)(x:ι→ℝ)(i:ι):op A x i=∑j,A i j*x j:=rfl
lemma op_add(A B:M ι):op (A+B)=op A+op B:=by ext x i;change ((A+B)*ᵥx) i=_;rw[Matrix.add_mulVec];rfl
lemma op_sub(A B:M ι):op (A-B)=op A-op B:=by
 ext x i;change ((A-B)*ᵥx) i=_;rw[Matrix.sub_mulVec];rfl
lemma op_mul(A B:M ι):op (A*B)=op A*op B:=by
 ext x i;change ((A*B)*ᵥx) i=(A*ᵥ(B*ᵥx)) i;rw[Matrix.mulVec_mulVec]
lemma op_one:op (1:M ι)=1:=by ext x i;change ((1:M ι)*ᵥx) i=x i;rw[Matrix.one_mulVec]
lemma op_pow(A:M ι)(n:ℕ):op (A^n)=(op A)^n:=by induction n with|zero=>simp[op_one]|succ n ih=>rw[pow_succ,pow_succ,op_mul,ih]
/-- Each row has its own absolute-sum test; the ambient space here genuinely
has the sup norm, not an ℓ² norm carrying a dimension-dependent loss. -/
theorem from_rows (A:M ι){b:ℝ}(hb:0≤b)(rows:∀i,∑j,|A i j|≤b):‖op A‖≤b:=by
 apply (op A).opNorm_le_bound hb;intro x
 apply (pi_norm_le_iff_of_nonneg (mul_nonneg hb (norm_nonneg x))).mpr;intro i
 rw[op_eval];apply (norm_sum_le _ _).trans
 calc
  ∑j,‖A i j*x j‖ ≤ ∑j,|A i j| *‖x‖:=by
    apply sum_le_sum;intro j _;rw[norm_mul,Real.norm_eq_abs];exact mul_le_mul_of_nonneg_left (norm_le_pi_norm x j) (abs_nonneg _)
  _ ≤ b*‖x‖:=by rw[←sum_mul];exact mul_le_mul_of_nonneg_right (rows i) (norm_nonneg x)
def P(A Q:M ι):ℕ→M ι
 | 0 =>0
 | n+1 =>Q+(1-Q*A)*P A Q n
lemma op_zero:op (0:M ι)=0:=by ext x i;change ((0:M ι)*ᵥx) i=0;rw[Matrix.zero_mulVec];rfl
lemma op_poly(A Q:M ι)(n:ℕ):op (P A Q n)=EndpointSeries.P (op A) (op Q) n:=by
 induction n with
 |zero=>exact op_zero
 |succ n ih=>rw[P,EndpointSeries.P,op_add,op_mul,op_sub,op_one,op_mul,ih]
theorem l1_power_inverse (T:(ι→ℝ)→L[ℝ](ι→ℝ))(A Q:M ι)(n:ℕ){ρ b η:ℝ}
  (pρ:0≤ρ)(pb:0≤b)(rows:∀i,∑j,|((1-Q*A)^n) i j|≤ρ)(poly:∀i,∑j,|(P A Q n) i j|≤b)
  (tail:‖op A-T‖≤η)(strict:ρ+b*η<1):
  ∃R:(ι→ℝ)→L[ℝ](ι→ℝ),T*R=1 ∧ R*T=1 ∧ ‖R‖≤b/(1-(ρ+b*η)) ∧
    ‖R-op (P A Q n)‖≤(ρ+b*η)*(b/(1-(ρ+b*η))):=by
  have re:=from_rows _ pρ rows;rw[op_pow,op_sub,op_one,op_mul] at re
  have pr:=from_rows _ pb poly;rw[op_poly] at pr ⊢
  exact EndpointSeries.powered_inverse T (op A) (op Q) n re pr tail strict
end
end SphericalDesigns.Construction.EndpointMatrix
