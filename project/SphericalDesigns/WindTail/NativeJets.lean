import SphericalDesigns.WindTail.DerivativeEnergy
namespace SphericalDesigns.Mask.Tail
open Real Finset MeasureTheory SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 1000000
lemma north_site (r i:ℕ)(t:ℝ):
 northCol (r+2) i t=gradNorm (r+2) i*(sin t*ph r (r+2+i) t):=by
 rw[north_core (r+1)]
 have ss:1-(cos t)^2=(sin t)^2:=by linarith only[sin_sq_add_cos_sq t]
 simp [ph,merCore,ss,pow_succ (sin t) r];ring
lemma east_site (r i:ℕ)(t:ℝ):
 eastCol (r+2) i t=gradNorm (r+2) i*((r+2:ℝ)*sin t*pg r (r+2+i) t):=by
 by_cases h:sin t=0
 · simp[eastCol,h]
 · rw[east_core (r+1) i t h]
   simp[pg,pow_succ (sin t) r];ring
lemma east_jet (r l:ℕ)(t:ℝ):
 HasDerivAt (fun z=>(r+2:ℝ)*sin z*pg r l z) ((r+2:ℝ)*(ph r l t-cos t*pg r l t)) t:=by
 have a:=((((hasDerivAt_sin t).pow (r+1)).mul (rawAngleD (r+2) l t)).const_mul (r+2:ℝ))
 convert a using 1
 · funext y;simp only[pg,Pi.mul_apply,Pi.pow_apply,pow_succ (sin y) r];ring
 · simp only[pg,ph,Pi.mul_apply,Pi.pow_apply,Nat.add_sub_cancel,show r+2+1=r+3 by omega,Nat.cast_add,Nat.cast_one,pow_succ (sin t) r];ring
def Nsum (r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):ℝ:=∑i,a i*northCol (r+2) i t
def Esum (r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):ℝ:=∑i,a i*eastCol (r+2) i t
theorem native_jets(r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):
 HasDerivAt (Nsum r k a) (modeSum r k a pw t) t ∧
 HasDerivAt (Esum r k a) ((r+2:ℝ)*(modeSum r k a ph t-cos t*modeSum r k a pg t)) t:=by
 have N:= (sum_der r k a t).2
 have E:=HasDerivAt.fun_sum (u:=univ) (fun (i:Fin (k+1)) _=> (east_jet r (r+2+i.val) t).const_mul (a i*gradNorm (r+2) i))
 constructor
 · convert N using 1
   funext z;simp only[Nsum,north_site,modeSum,mul_sum];apply sum_congr rfl;intro i _;ring
 · convert E using 1
   · funext z;simp only[Esum,east_site];apply sum_congr rfl;intro i _;ring
   · simp only[modeSum,mul_sum,←sum_sub_distrib,mul_sub,←sum_sub_distrib];apply sum_congr rfl;intro i _;ring
/-- Whole physical meridian derivative energy, not a conditional bound on an
abstract bandlimited vector. Includes the actual east derivative at the
previously removable polar singularities. -/
theorem native_derivative_energy {r k L:ℕ}(top:r+2+k<L)(a:Fin (k+1)→ℝ):
 (∫t in (0:ℝ)..π,sin t*((deriv (Nsum r k a) t)^2+(deriv (Esum r k a) t)^2))
 ≤(L:ℝ)^2*(2*∑i,(a i)^2):=by
 simp_rw[(native_jets _ _ _ _).1.deriv,(native_jets _ _ _ _).2.deriv]
 exact true_bochner_band top a
#print axioms native_derivative_energy
end
end SphericalDesigns.Mask.Tail
