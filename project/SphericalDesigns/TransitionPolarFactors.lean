import SphericalDesigns.TransitionSinc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
namespace SphericalDesigns.Construction.Transition
open Real Set SphereCert.Support
noncomputable section
theorem decreasing_sinc : AntitoneOn Real.sinc (Ioc 0 (97/50:ℝ)):=by
  let f:ℝ→ℝ:=fun x=>sin x/x
  have aux (x:ℝ)(hx:x∈Ioc 0 (97/50:ℝ)):
    HasDerivAt f ((cos x*x-sin x)/x^2) x:=by
      simpa [f] using ((hasDerivAt_sin x).div (hasDerivAt_id x) hx.1.ne')
  have g:AntitoneOn f (Ioc 0 (97/50:ℝ)):=by
    apply antitoneOn_of_deriv_nonpos (convex_Ioc ..)
    · exact fun x hx=>(aux x hx).continuousAt.continuousWithinAt
    · exact fun x hx=>(aux x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx;have h:=interior_subset hx
      rw[(aux x h).deriv];apply div_nonpos_of_nonpos_of_nonneg _ (sq_nonneg _)
      have w:= (reciprocal_sinc_derivative h).1
      have sp:=sin_pos_of_pos_of_lt_pi h.1 (by linarith[h.2,pi_gt_three])
      have q:cos x/sin x≤1/x:=by linarith
      exact sub_nonpos.mpr (by simpa using (div_le_div_iff₀ sp h.1).mp q)
  intro x hx y hy le;rw[Real.sinc_of_ne_zero hx.1.ne',Real.sinc_of_ne_zero hy.1.ne'];exact g hx hy le
def τ (i:Fin 4):ℚ:=![1340,1560,1640,1830] i
def σ (i:Fin 4):ℚ:=![6979/10000,6055/10000,5704/10000,4848/10000] i
def inflation:ℚ:=1001/1000
def argument (i:Fin 4):ℚ:=inflation*τ i/950
private theorem trigtest (i:Fin 4): 0<argument i ∧ argument i<97/50 ∧
   (∑k∈Finset.range 32,((argument i)^k/(Nat.factorial k:ℚ))*(((trigSigns k).1:ℤ):ℚ)) -
     1/10000000 > σ i*(argument i)*inflation^2:=by fin_cases i <;> decide +kernel
/-- The four strict physical sinc factors used for both polar/outer endpoints in
the transition band. Exact rational Taylor polynomials, valid for every L≥950. -/
theorem true_sinc_factors (i:Fin 4){L:ℝ}(hl:950≤L):
    (σ i:ℝ) < sinc ((inflation:ℝ)*(τ i:ℝ)/L)/(inflation:ℝ)^2:=by
  obtain ⟨pos,top,cert⟩:=trigtest i
  have p:(0:ℝ)<(argument i:ℝ):=by exact_mod_cast pos
  have h:(argument i:ℝ)<97/50:=by have z:=(Rat.cast_lt (K:=ℝ)).2 top;push_cast at z;exact z
  have val:= (sinCos_dyadic_error (n:=31) (B:=10000000) p (by linarith) (by decide) (by decide)).1
  have lo:= (abs_le.mp val).1
  have z: (σ i:ℝ)*(argument i:ℝ)*(inflation:ℝ)^2 <
     polyReal (fun k=>(trigSigns k).1) 31 (argument i:ℝ)-1/10000000:=by
    have v:=(Rat.cast_lt (K:=ℝ)).2 cert;push_cast at v;simpa[polyReal] using v
  have sqpos:(0:ℝ)<(inflation:ℝ)^2:=by norm_num[inflation]
  have y:(0:ℝ)<(inflation:ℝ)*(τ i:ℝ):=by
    have T:(0:ℚ)<τ i:=by fin_cases i <;> decide +kernel
    have tr:(0:ℝ)<(τ i:ℝ):=by exact_mod_cast T
    norm_num[inflation];positivity
  have yp:=div_pos y (show 0<L by linarith)
  have ub:(inflation:ℝ)*(τ i:ℝ)/L≤(argument i:ℝ):=by
    unfold argument;push_cast;exact div_le_div_of_nonneg_left y.le (by norm_num) hl
  have cmp:=decreasing_sinc ⟨yp,ub.trans h.le⟩ ⟨p,h.le⟩ ub
  apply (lt_div_iff₀ sqpos).mpr
  refine LT.lt.trans_le ?_ cmp
  rw[sinc_of_ne_zero p.ne'];apply (lt_div_iff₀ p).mpr;nlinarith only [lo,z]
end
end SphericalDesigns.Construction.Transition
