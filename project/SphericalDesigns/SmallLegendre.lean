import SphericalDesigns.NormalizedWaves

open Polynomial
open scoped Polynomial
namespace SphericalDesigns.Polar
noncomputable section
lemma raw0 (x:ℝ) : rawWave 0 0 x=1 := by
  apply Complex.ofReal_injective;rw [rawWave_complex];simp [legD,legendre,shiftedLegendre]
lemma raw1 (x:ℝ) : rawWave 0 1 x=x := by
  apply Complex.ofReal_injective;rw [rawWave_complex]
  norm_num [legD,legendre,shiftedLegendre,Finset.sum_range_succ]
  ring
lemma raw2 (x:ℝ) : rawWave 0 2 x=(3*x^2-1)/2 := by
  have h:=raw_bonnet 0 0 x;norm_num [raw0,raw1] at h;linear_combination h/2
lemma raw3 (x:ℝ) : rawWave 0 3 x=(5*x^3-3*x)/2 := by
  have h:=raw_bonnet 0 1 x;norm_num [raw1,raw2] at h;linear_combination h/3
lemma raw4 (x:ℝ) : rawWave 0 4 x=(35*x^4-30*x^2+3)/8 := by
  have h:=raw_bonnet 0 2 x;norm_num [raw2,raw3] at h;linear_combination h/4
lemma raw5 (x:ℝ) : rawWave 0 5 x=(63*x^5-70*x^3+15*x)/8 := by
  have h:=raw_bonnet 0 3 x;norm_num [raw3,raw4] at h;linear_combination h/5
end
end SphericalDesigns.Polar
