import SphericalDesigns.Dense.Jets
import SphericalDesigns.WindTail.SpectralLap
import SphericalDesigns.ZonalHessian

/-! The zero-order derivative is present in the finite construction.
Its Gram identity follows from the first associated-Legendre ladder
step. The constant harmonic is omitted. -/
namespace SphericalDesigns.Dense
open Finset Real MeasureTheory SphericalDesigns.Polar
open SphericalDesigns.Mask.Tail (projection_integral)
open scoped Interval
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def zPair (i j : ℕ) (x : ℝ) := gradNorm 0 i * gradNorm 0 j * radProd 1 i j x
def zDensity (k : ℕ) (v : Fin (k+1) → ℝ) (x : ℝ) :=
  ∑ i, ∑ j, v i*v j*zPair i j x

lemma zPair_cont (i j : ℕ) : Continuous (zPair i j) :=
  continuous_const.mul (cont_radProd ..)

lemma zPair_int {i j : ℕ} (a : 0 < i) (b : 0 < j) :
    (∫ x in (-1:ℝ)..1, zPair i j x) = if i=j then 2 else 0 := by
  unfold zPair
  rw [intervalIntegral.integral_const_mul]
  change gradNorm 0 i*gradNorm 0 j * radInn 1 i j = _
  split
  next h =>
    subst j
    obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero a.ne'
    have r := radInn_step 0 n (n+1)
    rw [show spec 0 = 0 by norm_num [spec],sub_zero] at r
    have v := normalized_radialL2 0 (n+1)
    have k := gradNorm_spec 0 (n+1) (by omega)
    rw [zero_add] at v k
    rw [r,←sq,←mul_assoc,k,v]
  next h => rw [radInn_degree_ne _ _ _ a b h,mul_zero]

lemma zDensity_cont (k : ℕ) (v : Fin (k+1) → ℝ) : Continuous (zDensity k v) :=
  continuous_finset_sum _ fun _ _ => continuous_finset_sum _ fun _ _ =>
    continuous_const.mul (zPair_cont ..)

lemma zDensity_int {k : ℕ} (v : Fin (k+1) → ℝ) (h : v 0 = 0) :
    (∫ x in (-1:ℝ)..1, zDensity k v x) = 2*∑ i, v i ^ 2 := by
  have c (i j : Fin (k+1)) : Continuous (fun x => v i*v j*zPair i j x) :=
    continuous_const.mul (zPair_cont ..)
  have u (i j : Fin (k+1)) :
      (∫ x in (-1:ℝ)..1, v i*v j*zPair i j x) = if i=j then 2*(v i)^2 else 0 := by
    rw [intervalIntegral.integral_const_mul]
    by_cases a : i=0
    · simp [a,h]
    by_cases b : j=0
    · simp [b,h,a]
    rw [zPair_int (Nat.pos_of_ne_zero (fun e => a (Fin.ext e))) (Nat.pos_of_ne_zero (fun e => b (Fin.ext e)))]
    simp only [Fin.val_inj]
    split;next e => subst j;ring
    next => ring
  unfold zDensity
  rw [intervalIntegral.integral_finset_sum (fun i _ =>
    (continuous_finset_sum _ (fun j _ => c i j)).intervalIntegrable ..),mul_sum]
  apply sum_congr rfl;intro i _
  rw [intervalIntegral.integral_finset_sum (fun j _ => (c i j).intervalIntegrable ..)]
  simp [u]

lemma zDensity_eval (k : ℕ) (v : Fin (k+1) → ℝ) (θ : ℝ) :
    zDensity k v (cos θ) = (∑ i, v i*northCol 0 i θ)^2 := by
  simp only [zDensity,sq,sum_mul,mul_sum]
  apply sum_congr rfl;intro i _;apply sum_congr rfl;intro j _
  simp only [north_zonal,zonalFactor,zPair,gradNorm,radProd,W,pow_one,
    show 1-cos θ^2=sin θ^2 by linarith only [sin_sq_add_cos_sq θ] ]
  ring

def density (m k : ℕ) (v : Fin (k+1) → ℝ) : ℝ → ℝ := match m with
  | 0 => zDensity k v
  | m+1 => gradDensity m k v

lemma density_cont (m k : ℕ) (v : Fin (k+1) → ℝ) : Continuous (density m k v) := by
  cases m
  · exact zDensity_cont ..
  · exact gradDensity_cont ..

lemma density_int {m k : ℕ} (v : Fin (k+1) → ℝ) (q : m=0 → v 0=0) :
    (∫ θ in (0:ℝ)..π, sin θ/2*density m k v (cos θ)) = ∑ i, v i ^ 2 := by
  have c : (∫ x in (-1:ℝ)..1, density m k v x) = 2*∑ i, v i ^ 2 := by
    cases m
    · exact zDensity_int _ (q rfl)
    · exact gradient_energy ..
  simp_rw [div_mul_eq_mul_div]
  rw [intervalIntegral.integral_div,projection_integral _ (density_cont ..),c]
  ring

lemma density_eval {θ : ℝ} (m k : ℕ) (v : Fin (k+1) → ℝ) (h : sin θ ≠ 0) :
    density m k v (cos θ) =
      (∑ i, v i*northCol m i θ)^2 + ((m:ℝ)*channel m k v θ/sin θ)^2 := by
  cases m with
  | zero => simp [density,zDensity_eval]
  | succ m => rw [density,gradDensity_eval _ _ _ _ h,channel_east]

end
end SphericalDesigns.Dense
