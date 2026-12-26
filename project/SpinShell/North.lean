import SpinShell.East
import SphericalDesigns.Interval.TangentBoxes
open Polynomial
open scoped Polynomial BigOperators Topology
namespace SphereCert.SpinShell
open SphericalDesigns.Polar
noncomputable section
theorem coeff_product_D (f g:ℝ→ℝ[X])(df dg:ℝ[X])(t:ℝ)
 (hf:∀ j,HasDerivAt (fun u=>(f u).coeff j) (df.coeff j) t)
 (hg:∀ j,HasDerivAt (fun u=>(g u).coeff j) (dg.coeff j) t)(j:ℕ):
 HasDerivAt (fun u=>(f u*g u).coeff j) ((df*g t+f t*dg).coeff j) t:=by
 simp only[coeff_add,coeff_mul]
 rw[← Finset.sum_add_distrib]
 exact HasDerivAt.fun_sum (u:=Finset.antidiagonal j) (fun ab _=>(hf ab.1).mul (hg ab.2))
def angleQuad (t:ℝ):ℝ[X]:=quad (Real.cos t) (Real.sin t)
def tangentQuad (t:ℝ):ℝ[X]:=quad (-(Real.sin t)) (Real.cos t)
theorem quad_D (t:ℝ)(j:ℕ):
 HasDerivAt (fun u=>(angleQuad u).coeff j) ((tangentQuad t).coeff j) t:=by
 unfold angleQuad tangentQuad quad
 simp only[coeff_sub,coeff_add,coeff_C_mul_X_pow,coeff_C_mul_X, coeff_C]
 rcases j with _|_j
 · simp;exact ((Real.hasDerivAt_sin t).div_const 2).neg
 · rcases _j with _|j
   · simpa using Real.hasDerivAt_cos t
   · cases j with
     | zero=>simpa using (Real.hasDerivAt_sin t).div_const 2
     | succ j=>simp;exact hasDerivAt_const _ _
theorem pow_coeff_D (n:ℕ)(t:ℝ)(j:ℕ):
 HasDerivAt (fun u=>(angleQuad u^(n+1)).coeff j)
 ((C ((n:ℝ)+1)*(angleQuad t^n*tangentQuad t)).coeff j) t:=by
 induction n generalizing j with
 | zero => simpa using quad_D t j
 | succ n ih =>
   have d:=coeff_product_D (fun u=>angleQuad u^(n+1)) angleQuad
      (C ((n:ℝ)+1)*(angleQuad t^n*tangentQuad t)) (tangentQuad t) t (ih) (quad_D t) j
   have h:C ((n:ℝ)+1)*(angleQuad t^n*tangentQuad t)*angleQuad t+
       angleQuad t^(n+1)*tangentQuad t=
       C ((((n+1:ℕ):ℝ))+1)*(angleQuad t^(n+1)*tangentQuad t):=by
     simp only[Nat.cast_add_one,map_add,map_one,pow_succ];ring
   change HasDerivAt (fun u=>(angleQuad u^(n+1)*angleQuad u).coeff j)
      ((C ((n:ℝ)+1)*(angleQuad t^n*tangentQuad t)*angleQuad t+
       angleQuad t^(n+1)*tangentQuad t).coeff j) t at d
   rw[h] at d
   simpa only[pow_succ _ (n+1)] using d
theorem shell_D (n:ℕ)(i:Fin (2*n+3))(θ:ℝ):
 HasDerivAt (fun u=>trueShell (n+1) i.val (Real.cos u) (Real.sin u))
 (((n:ℝ)+1)*advance (Tcol (-Real.sin θ) (Real.cos θ))
        (fun k:Fin (2*n+1)=>trueShell n k.val (Real.cos θ) (Real.sin θ)) i) θ:=by
 have sg:=pow_coeff_D n θ i.val
 have d:=sg.const_mul (weight (n+1) i.val)
 have mix:=weighted_mixed n i (Real.cos θ) (Real.sin θ) (coeffBand (-Real.sin θ) (Real.cos θ))
 have he:@liftCol (2*n) (coeffBand (-Real.sin θ) (Real.cos θ))=Tcol (-Real.sin θ) (Real.cos θ):=
    funext (fun k=>lift_coeffBand _ _ k)
 rw[he,polyBand_coeffBand] at mix
 rw[← mix]
 convert d using 1
 simp only[tangentQuad,angleQuad,coeff_C_mul];ring
lemma raw_radial_event (n m k:ℕ)(hn:m+k=n+1)(i:Fin (2*n+3))(hi:i.val=m+k+m)(θ:ℝ)(hs:Real.sin θ≠0):
 radialCol m k =ᶠ[nhds θ] fun u=> (Real.sqrt (2*(m+k:ℝ)+1) * eigInv m k)*
       trueShell (n+1) i.val (Real.cos u) (Real.sin u):=by
 have hy:∀ᶠ u in nhds θ,Real.sin u≠0:=Real.continuous_sin.continuousAt.eventually_ne hs
 filter_upwards [hy] with u hu
 unfold radialCol
 rw [positive_actual m k _ _ (Real.cos_sq_add_sin_sq u) hu,←hn,hi];ring
theorem source_north (n m k:ℕ)(hn:m+k=n+1)(i:Fin (2*n+3))(hi:i.val=m+k+m)(θ:ℝ)(hs:Real.sin θ≠0):
 northCol m k θ=(Real.sqrt (2*(m+k:ℝ)+1)*eigInv m k)*((n:ℝ)+1)*
   advance (Tcol (-Real.sin θ) (Real.cos θ))
      (fun j:Fin (2*n+1)=>trueShell n j.val (Real.cos θ) (Real.sin θ)) i:=by
 unfold northCol
 have d:=(shell_D n i θ).const_mul (Real.sqrt (2*(m+k:ℝ)+1)*eigInv m k)
 rw[(d.congr_of_eventuallyEq (raw_radial_event n m k hn i hi θ hs)).deriv];ring
theorem source_east (n m k:ℕ)(hn:m+k=n+1)(i:Fin (2*n+3))(hi:i.val=m+k+m)(θ:ℝ)(hs:Real.sin θ≠0):
 eastCol m k θ=(Real.sqrt (2*(m+k:ℝ)+1)*eigInv m k)*((n:ℝ)+1)*
   advance (liftCol eastBand) (fun j:Fin (2*n+1)=>trueShell n j.val (Real.cos θ) (Real.sin θ)) i:=by
 have e:=east_without_singular n i (Real.cos θ) (Real.sin θ)
 have hi':(i.val:ℝ)-((n:ℝ)+1)=m:=by exact_mod_cast (show (i.val:ℤ)-((n:ℤ)+1)=m by omega)
 rw[hi'] at e
 unfold eastCol
 rw[(raw_radial_event n m k hn i hi θ hs).eq_of_nhds,div_eq_iff hs]
 linear_combination (Real.sqrt (2*(m+k:ℝ)+1)*eigInv m k)*e
#print axioms shell_D
#print axioms source_north
#print axioms source_east
end
end SphereCert.SpinShell
