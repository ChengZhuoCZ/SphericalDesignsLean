import SphericalDesigns.LatitudeJetConvolution
import SphericalDesigns.LatitudeCharacteristicSeries
import Mathlib.Analysis.Calculus.Deriv.Star
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 700000
lemma phase_flip(s x:ℝ):conj (W s x)=W s (-x):=by
 unfold W;rw[←Complex.exp_conj];congr 1;simp
lemma t_flip(s:ℝ):W s (-1)*tchar s=conj (tchar s):=by
 by_cases hs:s=0
 · subst s;norm_num [W,tchar]
 have h:=tchar_exact s
 have u:=congrArg (fun z:ℂ=>conj z) h
 simp only[map_mul,map_sub,map_one,Complex.conj_ofReal,Complex.conj_I,phase_flip] at u
 have e:W s (-1)*W s 1=1:=by rw[←w_add];simp[W]
 apply mul_left_cancel₀ (show (s:ℂ)*I≠0 from mul_ne_zero (Complex.ofReal_ne_zero.mpr hs) I_ne_zero)
 linear_combination (norm:=ring) W s (-1)*h+u+e
theorem source_conj(k:ℤ)(v:ℝ):W v (-1)*(tchar (ν k v)*bchar (ν k v))=conj (tchar (ν k v)*bchar (ν k v)):=by
 have p:=congrArg (fun z:ℂ=>conj z) (periodic_amplitude k v)
 simp only[phase_flip] at p
 rw[←p,←mul_assoc,t_flip,map_mul,real_characteristic,Complex.conj_ofReal]
theorem reflected_jets(r:ℕ)(k:ℤ)(v:ℝ):gradChar r 1 k v=conj (gradChar r 0 k v):=by
 induction r generalizing v with
 | zero=>simp only[gradChar,iteratedDeriv_zero,neg_zero];rw[show W v 0=1 by simp[W],one_mul];exact source_conj k v
 | succ r ih=>
   have h:gradChar r 1 k=fun v=>star (gradChar r 0 k v):=funext ih
   unfold gradChar;rw[iteratedDeriv_succ,iteratedDeriv_succ]
   change deriv (gradChar r 1 k) v=star (deriv (gradChar r 0 k) v)
   rw[h,deriv.star]
#print axioms reflected_jets
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
