import SphericalDesigns.LatitudeQuadrature
import SphericalDesigns.SmallLegendre

open Polynomial
open scoped BigOperators Polynomial
namespace SphericalDesigns.Polar
noncomputable section

lemma square_of_real_zonal {t:ℕ} (z:Fin (t+1) → ℝ) (hin:∀ i,|z i|<1) (hi:Function.Injective z)
  (hz:∀ k,0<k → k≤t → (∑ i,rawWave 0 k (z i))=0): HasSquareDesign t := by
  apply square_of_latitudes z hin hi
  intro k hp ht
  have h:=congrArg (fun y:ℝ => (y:ℂ)) (hz k hp ht)
  push_cast at h
  simpa only [rawWave_complex,legD,Function.iterate_zero_apply] using h

private lemma strictSq {a b : ℝ} (ha : 0≤a) (hb : 0≤b) (h : a^2<b^2) : a<b :=
  (sq_lt_sq₀ ha hb).mp h

theorem small3 (a b:ℝ) (bound0:0<a) (bound1:a<b) (bound2:b<1)
    (h2 : a^2 + b^2 = 4/6)  : HasSquareDesign 3 := by
  let z : Fin 4 → ℝ := ![-b,-a,a,b]
  apply square_of_real_zonal z
  · intro i; fin_cases i <;> rw [abs_lt] <;> norm_num [z] <;> constructor <;> linarith
  · intro i j hij; fin_cases i <;> fin_cases j <;> norm_num [z] at * <;> linarith
  · intro k hk ht
    interval_cases k <;> try omega
    all_goals norm_num [Fin.sum_univ_succ,z,raw1,raw2,raw3,raw4,raw5] <;>
      first | (ring; done) | linear_combination 3*h2 | linear_combination (35/4:ℝ)*h4-(15/2:ℝ)*h2
theorem small4 (a b:ℝ) (bound0:0<a) (bound1:a<b) (bound2:b<1)
    (h2 : a^2 + b^2 = 5/6) (h4 : a^4 + b^4 = 5/10) : HasSquareDesign 4 := by
  let z : Fin 5 → ℝ := ![-b,-a,0,a,b]
  apply square_of_real_zonal z
  · intro i; fin_cases i <;> rw [abs_lt] <;> norm_num [z] <;> constructor <;> linarith
  · intro i j hij; fin_cases i <;> fin_cases j <;> norm_num [z] at * <;> linarith
  · intro k hk ht
    interval_cases k <;> try omega
    all_goals norm_num [Fin.sum_univ_succ,z,raw1,raw2,raw3,raw4,raw5] <;>
      first | (ring; done) | linear_combination 3*h2 | linear_combination (35/4:ℝ)*h4-(15/2:ℝ)*h2
theorem small5 (a b c:ℝ) (bound0:0<a) (bound1:a<b) (bound2:b<c) (bound3:c<1)
    (h2 : a^2 + b^2 + c^2 = 6/6) (h4 : a^4 + b^4 + c^4 = 6/10) : HasSquareDesign 5 := by
  let z : Fin 6 → ℝ := ![-c,-b,-a,a,b,c]
  apply square_of_real_zonal z
  · intro i; fin_cases i <;> rw [abs_lt] <;> norm_num [z] <;> constructor <;> linarith
  · intro i j hij; fin_cases i <;> fin_cases j <;> norm_num [z] at * <;> linarith
  · intro k hk ht
    interval_cases k <;> try omega
    all_goals norm_num [Fin.sum_univ_succ,z,raw1,raw2,raw3,raw4,raw5] <;>
      first | (ring; done) | linear_combination 3*h2 | linear_combination (35/4:ℝ)*h4-(15/2:ℝ)*h2

end
end SphericalDesigns.Polar
