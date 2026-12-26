import SphericalDesigns.Dense.AxialMean

/-! Control of the finite cosine expansion in the original test norm,
using the addition formula on the sphere and a nonaliasing circle. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

open Metric
variable {t d : ℕ} {x : Vec}

lemma diagonal (p : Sphere2) (n : ℕ) :
    (∑ i : HarmIdx (n+1), (rval (n+1) p i/scaleEig (n+1))^2) ≤ 2 := by
  have h : (realLegendre (n+1)).eval 1=1 := by
    apply Complex.ofReal_injective
    rw [←evalOne_real_map,map_realLegendre,legendre_at_one,Complex.ofReal_one]
  have b := realAddition p p n
  rw [real_inner_self_eq_norm_sq,mem_sphere_zero_iff_norm.mp p.property,one_pow,h,mul_one] at b
  simp only [div_pow,←sum_div]
  simp_rw [←sq] at b
  rw [b,scaleEig,sq_sqrt (by positivity)]
  push_cast
  rw [div_le_iff₀ (by positivity)]
  nlinarith only [sq_nonneg (n:ℝ),Nat.cast_nonneg (α:=ℝ) n]

lemma observation_le (l : t+1≤999) (p : Sphere2) : ‖observation t p‖ ≤ 50 := by
  apply (cut_le _).trans
  apply le_of_sq_le_sq _ (by norm_num)
  rw [EuclideanSpace.norm_sq_eq,Fintype.sum_sigma]
  simp only [scaledRows,PiLp.toLp_apply,Real.norm_eq_abs,sq_abs]
  refine (sum_le_sum (fun (n : Fin t) _ => diagonal p n)).trans ?_
  rw [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  have b : (t:ℝ) ≤ 999 := by exact_mod_cast (show t ≤ 999 by omega)
  linarith only [b]

def axialRows (t : ℕ) (θ : ℝ) : Rows t :=
  WithLp.toLp 2 fun i => if i.1.val=0 then observation t (latlon θ 0) i else 0

lemma axialRows_le (l : t+1≤999) (θ : ℝ) : ‖axialRows t θ‖ ≤ 50 := by
  apply le_trans _ (observation_le l (latlon θ 0))
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
  apply sum_le_sum;intro i _
  simp only [axialRows,PiLp.toLp_apply]
  split
  · exact le_rfl
  · simp only [norm_zero,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow];exact sq_nonneg _

lemma axis_at (y : Rows t) (θ : ℝ) : ⟪y,axialRows t θ⟫ = axis y θ := by
  rw [inner_channels _ _ (fun m k => if m.val=0 then radialCol 0 k θ else 0) (by
    intro i
    simp only [axialRows,PiLp.toLp_apply,observe_mode,real_latlon]
    by_cases e : i.1.val=0 <;> simp [e,trig,realModeNorm])]
  rw [sum_eq_single_of_mem 0 (mem_univ _)]
  · simp only [Fin.val_zero,if_true];rfl
  · intro m _ h
    simp [show m.val≠0 from fun a => h (Fin.ext a)]

lemma axis_le (l : t+1≤999) (y : Rows t) (θ : ℝ) : |axis y θ| ≤ 50*‖y‖ := by
  rw [←axis_at,mul_comm]
  exact (abs_real_inner_le_norm ..).trans (mul_le_mul_of_nonneg_left (axialRows_le l θ)
    (norm_nonneg _))

def cosineSeries (n : ℕ) (x : Vec) : Spectrum n := fun i => x i/realModeNorm i

lemma scale_cap (i : ℕ) : 0 < realModeNorm i ∧ realModeNorm i ≤ 2 := by
  by_cases h : i=0
  · norm_num [realModeNorm,h]
  · rw [realModeNorm,if_neg h]
    exact ⟨by positivity,by rw [sqrt_le_iff];norm_num⟩

lemma series_eq (n : ℕ) (x : Vec) (φ : ℝ) :
    series true (cosineSeries n x) φ = expand (n+1) 0 x (φ/2) := by
  rw [series,expand,dot,←Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl;intro i _
  simp only [trig,if_true,cosineSeries,waveF,freq,Nat.cast_zero,add_zero,
    show 2*(i.val:ℝ)*(φ/2) = i.val*φ by ring]
  have h := (scale_cap i).1
  field_simp

lemma series_size {y : Rows t} (n : ℕ) (e : expand (n+1) 0 x = axis y) (l : t+1≤999)
    (i : Fin (n+1)) :
    |x i| ≤ 100*‖y‖ := by
  let q := 2*(n+1)
  have b := isolated_energy (q:=q) le_rfl true (cosineSeries n x) (by simp)
  have c : energy q 0 true (cosineSeries n x) ≤ (q:ℝ)*(50*‖y‖)^2 := by
    unfold energy
    conv_rhs => rw [←nsmul_eq_mul,←Fintype.card_fin q,←card_univ,←sum_const]
    apply sum_le_sum;intro j _
    rw [series_eq,e,←sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) (axis_le l y _) 2
  have p := le_of_mul_le_mul_left (b.trans c) (show (0:ℝ)<q by unfold q;positivity)
  have k : |cosineSeries n x i| ≤ 50*‖y‖ := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [sq_abs]
    exact (single_le_sum (f:=fun j => (cosineSeries n x j)^2) (fun _ _ => sq_nonneg _)
      (mem_univ i)).trans p
  rw [cosineSeries,abs_div,abs_of_pos (scale_cap i).1,div_le_iff₀ (scale_cap i).1] at k
  exact k.trans ((mul_le_mul_of_nonneg_left (scale_cap i).2 (by positivity)).trans_eq (by ring))

theorem expansion_size (l : t+1≤999) (y : Rows t) (s : d≤512) (e : expand d 0 x = axis y) :
    size d x ≤ 51200*‖y‖ := by
  cases d with
  | zero => simp [size]
  | succ n =>
    rw [size,←Fin.sum_univ_eq_sum_range]
    refine (sum_le_sum (fun i _ => series_size n e l i)).trans ?_
    rw [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
    have h : ((n+1:ℕ):ℝ) ≤ 512 := by exact_mod_cast s
    exact (mul_le_mul_of_nonneg_right h (by positivity)).trans_eq (by ring)

end
end SphericalDesigns.Dense

