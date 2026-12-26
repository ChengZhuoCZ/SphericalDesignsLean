import SphericalDesigns.LatitudeParameterTaylor
namespace SphericalDesigns.Construction.BoxFFT.Param
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1800000
/-- Each j abstracts a frequency and the copy j or j+1 selected by beta.
The root of unity and beta may be absorbed into w_j, including their signs. -/
def waveSum {ι:Type*}[Fintype ι](s:Bool)(a:ℝ)(t:ι→ℝ)(w:ι→ℂ):ℂ:=∑j,w j*(tf s (a*t j):ℝ)
def projectedTerms {ι:Type*}[Fintype ι](s:Bool)(n:ℕ)(c d:ℝ)(t:ι→ℝ)(w:ι→ℂ):ℂ:=∑j,w j*(trigPoly s n (c*t j) (d*t j):ℝ)
def block {ι:Type*}[Fintype ι](s:Bool)(k:ℕ)(c δ:ℝ)(t:ι→ℝ)(w:ι→ℂ):ℂ:=
 ∑j,w j*(((δ*t j)^k/(k.factorial:ℝ)*(if s then (angleTerms k (c*t j)).1 else (angleTerms k (c*t j)).2):ℝ):ℂ)
theorem distributed {ι:Type*}[Fintype ι](s:Bool)(n:ℕ)(c δ ξ:ℝ)(t:ι→ℝ)(w:ι→ℂ):
 projectedTerms s n c (ξ*δ) t w=∑k∈range (n+1),(ξ:ℂ)^k*block s k c δ t w:=by
 unfold projectedTerms block trigPoly; simp only[Complex.ofReal_sum,Finset.mul_sum]
 rw[Finset.sum_comm];apply Finset.sum_congr rfl;intro k _;apply Finset.sum_congr rfl;intro j _
 push_cast;ring
/-- The radius on a continuous parameter box is a sum of the norms of actual
DFTs of the four derivatives, NOT a sum of pointwise derivative bounds. -/
theorem fivedft {ι:Type*}[Fintype ι](s:Bool)(c δ ξ:ℝ)(t:ι→ℝ)(w:ι→ℂ)
 (pd:0≤δ)(pe:|ξ|≤1)(bt:∀j,w j≠0→|t j|≤55/100):
 ‖waveSum s (c+ξ*δ) t w-block s 0 c δ t w‖ ≤
  (∑j,‖w j‖)*((55/100)*δ)^5/120 + ∑k∈range 4,‖block s (k+1) c δ t w‖:=by
 have base:‖waveSum s (c+ξ*δ) t w-projectedTerms s 4 c (ξ*δ) t w‖≤
   (∑j,‖w j‖)*(((55/100)*δ)^5/120):=by
  unfold waveSum projectedTerms;rw[←Finset.sum_sub_distrib,Finset.sum_mul]
  apply (norm_sum_le _ _).trans;apply Finset.sum_le_sum;intro j _
  by_cases hz:w j=0
  · simp[hz]
  rw[←mul_sub,norm_mul,←Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  exact manuscript_fifth s c (t j) (ξ*δ) δ (bt j hz) (by rw[abs_mul,abs_of_nonneg pd];simpa using mul_le_mul_of_nonneg_right pe pd)
 have ex:projectedTerms s 4 c (ξ*δ) t w = block s 0 c δ t w+∑k∈range 4,(ξ:ℂ)^(k+1)*block s (k+1) c δ t w:=by
  rw[distributed,Finset.sum_range_succ'];simp only[pow_zero,one_mul];abel
 have tr:‖projectedTerms s 4 c (ξ*δ) t w-block s 0 c δ t w‖ ≤∑k∈range 4,‖block s (k+1) c δ t w‖:=by
  rw[ex,add_sub_cancel_left];apply (norm_sum_le _ _).trans;apply Finset.sum_le_sum;intro k _
  rw[norm_mul,norm_pow,Complex.norm_real,Real.norm_eq_abs];exact (mul_le_mul_of_nonneg_right (pow_le_one₀ (abs_nonneg _) pe) (norm_nonneg _)).trans_eq (one_mul _)
 calc
  _ ≤ ‖waveSum s (c+ξ*δ) t w-projectedTerms s 4 c (ξ*δ) t w‖ + ‖projectedTerms s 4 c (ξ*δ) t w-block s 0 c δ t w‖:=norm_sub_le_norm_sub_add_norm_sub ..
  _ ≤ _:=by rw[mul_div_assoc]; exact add_le_add base tr
end
end SphericalDesigns.Construction.BoxFFT.Param
