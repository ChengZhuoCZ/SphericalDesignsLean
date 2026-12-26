import SphericalDesigns.Dense.AxialCosine
import SphericalDesigns.Dense.PolygonSum

/-! Continuous normalization for order zero. Orthogonality against
degree zero uses the marginal dz/2 of normalized spherical area. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

open MeasureTheory
open Mask.Tail (projection_integral)
open scoped Interval
variable {t d k : ℕ} {x : Vec}

lemma axial_integral (k : ℕ) (h : k ≠ 0) :
    (∫ θ in (0:ℝ)..π, sin θ*radialCol 0 k θ) = 0 := by
  have a (θ : ℝ) : radialCol 0 k θ = gradNorm 0 k * radProd 0 k 0 (cos θ) := by
    simp only [radialCol,actualWave,pow_zero,zero_add,gradNorm,radProd,W,raw0];ring
  simp_rw [a]
  rw [projection_integral (fun r => gradNorm 0 k*radProd 0 k 0 r)
    (continuous_const.mul (cont_radProd ..)),intervalIntegral.integral_const_mul]
  change gradNorm 0 k * radInn 0 k 0 = _
  rw [radInn_degree_ne _ _ _ (Nat.zero_le _) le_rfl h,mul_zero]

lemma axial_zero (v : Fin (k+1) → ℝ) (h : v 0=0) :
    (∫ θ in (0:ℝ)..π, sin θ*channel 0 k v θ) = 0 := by
  have e (θ : ℝ) : sin θ*channel 0 k v θ =
      ∑ i, v i * (sin θ*radialCol 0 i θ) := by
    rw [channel,mul_sum];exact sum_congr rfl fun _ _ => by ring
  have c (i : Fin (k+1)) : Continuous fun θ => v i*(sin θ*radialCol 0 i θ) :=
    continuous_const.mul (continuous_sin.mul (show Differentiable ℝ (radialCol 0 i)
      from radialDiff 0 i).continuous)
  simp_rw [e]
  rw [intervalIntegral.integral_finset_sum (fun i _ => (c i).intervalIntegrable ..)]
  apply sum_eq_zero;intro i _
  rw [intervalIntegral.integral_const_mul]
  by_cases u : i.val=0
  · rw [show i=0 from Fin.ext u,h,zero_mul]
  · rw [axial_integral _ u,mul_zero]

lemma mean_zero (y : Rows t) (e : expand d 0 x = axis y) :
    (∑ i ∈ range d, x i * Cint i)=0 := by
  have h : (∫ θ in (0:ℝ)..π, sin θ*axis y θ)=0 :=
    axial_zero _ (zero_coeff y 0 rfl)
  have c (i : ℕ) : Continuous fun θ => x i*Cfun i θ := continuous_const.mul (Ccont i)
  have j (θ : ℝ) : (∑ i ∈ range d, x i*Cfun i θ) = (sin θ*axis y θ)/4 := by
    rw [←e,expand,dot,mul_sum,sum_div]
    apply sum_congr rfl;intro i _
    simp only [Cfun,waveF,if_true,freq,Nat.cast_zero,add_zero];ring
  have v := intervalIntegral.integral_finset_sum (a:=(0:ℝ)) (b:=π) (μ:=volume)
    (fun i (_ : i ∈ range d) => (c i).intervalIntegrable ..)
  simp_rw [j,intervalIntegral.integral_div,h,zero_div,intervalIntegral.integral_const_mul] at v
  exact v.symm

lemma axial_residual {A : Chart} {E O : Data} {ps : List Plan} (z : Ready A E O ps)
    (y : Rows t) (e : expand (dim E) 0 x = axis y) :
    |∑ j : Node A, axis y (theta j)| ≤ size (dim E) x * (2/10^10) := by
  have u : (∑ j : Node A, axis y (theta j)) =
      ∑ i ∈ range (dim E), x i * (moment A i-2*A.L^2*Cint i) := by
    simp_rw [mul_sub]
    rw [sum_sub_distrib]
    have m : (∑ i ∈ range (dim E), x i * (2*A.L^2*Cint i)) = 0 := by
      simp_rw [mul_left_comm (x _) (2*A.L^2)]
      rw [←mul_sum,mean_zero y e,mul_zero]
    rw [m,sub_zero,←e]
    simp only [expand,dot,moment,mul_sum]
    rw [sum_comm]
  rw [u,size,sum_mul]
  exact (abs_sum_le_sum_abs ..).trans (sum_le_sum fun i hi =>
    mul_bound le_rfl (z.moment_bound (mem_range.mp hi)))

end
end SphericalDesigns.Dense

