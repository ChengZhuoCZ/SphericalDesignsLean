import SphericalDesigns.LatitudeManuscriptSign
import SphericalDesigns.LatitudeExteriorGrid
namespace SphericalDesigns.Construction.BoxFFT.Conjugation
open Real Complex Finset MeasureTheory
open Latitude.Kernel
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1400000
def Hermitian (g:ℝ→ℂ):Prop:=∀x,g (-x)=conj (g x)
lemma herm_source (n:ℕ):Hermitian (source n):=by
 intro x;simp only[source,Complex.ofReal_neg,map_neg,map_pow,map_mul,Complex.conj_I,Complex.conj_ofReal,neg_mul,mul_neg]
lemma tau_conj (x:ℝ):tauFun (-x)=conj (tauFun x):=by
 unfold tauFun intervalIntegral; simp only[map_sub,←integral_conj]
 congr 1 <;> apply integral_congr_ae <;> filter_upwards with t <;>rw[←Complex.exp_conj] <;>congr 1 <;>norm_num <;>ring <;> exact Or.inl (Or.inl (map_ofNat _ _).symm)
lemma herm_mass (a h:ℝ):Hermitian (massSource a h):=by
 intro x;unfold massSource;rw[neg_div,neg_div,tau_conj,Real.cos_neg];simp only[map_mul,Complex.conj_ofReal]
lemma pair_reflect (s:Bool)(a x:ℝ){g:ℝ→ℂ}(h:Hermitian g):
  component s (Latitude.pairAt a (1-x) g) = conj (component s (Latitude.pairAt a x g)):=by
 have e:a*(1-x)=-(a*x-a):=by ring
 have f:a*(1-x)-a=-(a*x):=by ring
 have eq: -(a*x-a)- -(a*x)=a*x-(a*x-a):=by ring
 unfold Latitude.pairAt twoInverse component
 rw[f,e,eq,h,h]
 cases s <;>simp only[ite_true,ite_false,Bool.false_eq_true,mul_neg,Real.cos_neg,Real.sin_neg,Complex.ofReal_neg,map_div₀,map_sub,map_mul,Complex.conj_ofReal,Complex.conj_I] <;>ring
lemma exterior_reflect(r c:Bool)(a x:ℝ)(d:Real.sin (a/2)≠0):
 exteriorActual r c a (1-x) = conj (exteriorActual r c a x):=by
 rw[external_atom r c a (1-x) d,external_atom r c a x d]
 have aeq:a*(1-x-1/2)= -(a*(x-1/2)):=by ring
 have ph:phiP (1-x)= -conj (phiP x):=by
  rw[show 1-x= -x+1 by ring,phi_shift];congr 1;unfold phiP;rw[←Complex.exp_conj];congr 1;norm_num <;>ring
 rw[ph]
 cases r <;>cases c <;>simp only[atom,parityI,Bool.false_eq_true,reduceCtorEq,ite_true,ite_false,aeq,Real.sin_neg,Real.cos_neg,neg_div,Complex.ofReal_neg,map_mul,Complex.conj_ofReal,Complex.conj_I,map_one] <;>ring
theorem blended {f:ℝ→ℂ}(h:∀x,f (1-x)=conj (f x)):Hermitian (Operator.blendF f):=by
 intro x
 have e:f (-x)=conj (f (x+1)):=by rw[←h,show 1-(x+1)= -x by ring]
 unfold Operator.blendF
 rw[e,show -x+1=1-x by ring,h,Latitude.complement_blend]
 push_cast; simp only[map_add,map_sub,map_mul,Complex.conj_ofReal,map_one];ring
theorem actual_hermitian (r c:Bool)(n:ℕ){a h:ℝ}(d:Real.sin (a/2)≠0):
 Hermitian (Operator.blendF (exteriorActual r c a)) ∧
 Hermitian (Operator.blendF (fun x=>component r (Latitude.pairAt a x (massSource a h)))) ∧
 Hermitian (Operator.blendF (fun x=>component r (Latitude.pairAt a x (source n)))):=
 ⟨blended (fun x=>exterior_reflect r c a x d), blended (fun x=>pair_reflect r a x (herm_mass a h)),
 blended (fun x=>pair_reflect r a x (herm_source n))⟩
lemma phase_negate(k:ℤ)(x:ℝ):phase k (-x)=conj (phase k x):=by
 unfold phase freq;rw[←Complex.exp_conj];congr 1;norm_num <;>ring <;> exact Or.inl (Or.inl (map_ofNat _ _).symm)
theorem physical_real {f:ℝ→ℂ}(hf:Continuous f)(hg:Hermitian (Operator.blendF f))(k:ℤ):
 (Operator.physCoeff f k).im=0:=by
 let g:=fun x:ℝ=>Operator.blendF f x * phase (-k) x
 have hI:IntervalIntegrable g volume (-(1/2:ℝ)) (1/2:ℝ):=((Operator.continuousF hf).mul (phase_cont _)).intervalIntegrable ..
 have sym(x:ℝ):g (-x)=conj (g x):=by unfold g;rw[hg,phase_negate,map_mul]
 have e:(∫x in (-(1/2:ℝ))..1/2,g x)=conj (∫x in (-(1/2:ℝ))..1/2,g x):=by
   calc
    _ = ∫x in (-(1/2:ℝ))..1/2,g (-x):=by rw[intervalIntegral.integral_comp_neg,neg_neg]
    _ = ∫x in (-(1/2:ℝ))..1/2,conj (g x):=by simp only[sym]
    _ = _ := Complex.conjCLE.toContinuousLinearMap.intervalIntegral_comp_comm hI
 change (∫x in (-(1/2:ℝ))..1/2,g x).im=0
 have t:=congrArg Complex.im e;simp only[Complex.conj_im] at t;linarith
end
end SphericalDesigns.Construction.BoxFFT.Conjugation
