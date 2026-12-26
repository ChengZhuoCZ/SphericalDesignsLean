import SphericalDesigns.LatitudeResidueTail
import SphericalDesigns.LatitudeCyclicTest
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Finset Complex
noncomputable section
variable {p:ℕ}[NeZero p]
lemma same_class(l:ℤ)(j:ZMod p):((p:ℤ)∣l-(j.val:ℤ)) ↔ j=(l:ZMod p):=by
 rw[←ZMod.intCast_eq_intCast_iff_dvd_sub (j.val:ℤ) l,Int.cast_natCast,ZMod.natCast_zmod_val]
/-- Read the exact infinite, already periodized physical column against any
finite-grid observable. The full residue class is used before the finite sum. -/
theorem read_period (c:ℤ→ℂ)(A:ZMod p→ℂ)(ac:Summable (fun k=>‖c k‖)):
 HasSum (fun l:ℤ=>A (l:ZMod p)*c l) (∑j:ZMod p,A j*sourcePeriod c p j.val):=by
 classical
 have h(j:ZMod p):Summable (fun l:ℤ=>if (p:ℤ)∣l-(j.val:ℤ) then c l else 0):=by
  apply Summable.of_norm_bounded ac
  intro l;split_ifs <;>simp
 have u:=hasSum_sum (s:=univ) (a:=fun j:ZMod p=>A j*sourcePeriod c p j.val)
   (f:=fun (j:ZMod p)(l:ℤ)=>A j*(if (p:ℤ)∣l-(j.val:ℤ) then c l else 0))
   (fun j _=>(h j).hasSum.mul_left (A j))
 apply u.congr_fun;intro l
 simp_rw[same_class,mul_ite,mul_zero]
 simp
/-- The standard-sign coefficients of a continuous window admit their
genuine spectral sum at every point of the principal interval. -/
theorem symbol_series (f:ℝ→ℂ)(cont:Continuous f)(ac:Summable (fun k=>‖physCoeff f k‖))
 {x:ℝ}(hx:x∈Set.Icc (-(1/2):ℝ) (1/2)):
 HasSum (fun k:ℤ=>physCoeff f k*phase k x) (blendF f x):=by
 have s:Summable (fourierCoeff (period f cont)):=ac.of_norm.congr (fun j=>(standard_fourier f cont j).symm)
 have e:=has_pointwise_sum_fourier_series_of_summable s (x:AddCircle (1:ℝ))
 rw[period_on cont hx] at e
 convert e using 1;funext j;rw[standard_fourier,fourier_coe_apply,smul_eq_mul];unfold phase freq
 congr 2;push_cast;ring
#print axioms read_period
#print axioms symbol_series
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
