import SphericalDesigns.RightInverse
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Analysis.Normed.Ring.Units
namespace SphericalDesigns.CanonicalRight
open scoped InnerProductSpace InnerProduct
open ContinuousLinearMap
noncomputable section
variable {E F:Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
def gram(J:E→L[ℝ]F):F→L[ℝ]F:=J.comp (J†)
def solve(J:E→L[ℝ]F):F→L[ℝ]E:=(J†).comp (Ring.inverse (gram J))
lemma energy(J:E→L[ℝ]F)(y:F):‖(J†) y‖^2=⟪y,gram J y⟫_ℝ:=
 (real_inner_self_eq_norm_sq _).symm.trans (J.adjoint_inner_left _ _)
lemma unit_of_coercive(J:E→L[ℝ]F){s:ℝ}(pos:0<s)(lower:∀y:F,s*‖y‖≤‖(J†) y‖):IsUnit (gram J):=by
 apply ContinuousLinearMap.isUnit_iff_bijective.mpr
 have ker (x:F)(zero:gram J x=0):x=0:=by
  have e:=energy J x;rw[zero,inner_zero_right] at e
  obtain ha:=lower x
  have n:‖(J†) x‖=0:=by nlinarith only[e,sq_nonneg (‖(J†) x‖-1)]
  rw[n] at ha;exact norm_eq_zero.mp (le_antisymm (nonpos_of_mul_nonpos_right ha pos) (norm_nonneg _))
 have inj:Function.Injective (gram J):=fun a b h=>sub_eq_zero.mp (ker _ (by rw[map_sub,h,sub_self]))
 exact ⟨inj,(LinearMap.injective_iff_surjective (f:=(gram J).toLinearMap)).mp inj⟩
lemma solves(J:E→L[ℝ]F)(ok:IsUnit (gram J))(z:F):J (solve J z)=z:=by
 change (gram J*Ring.inverse (gram J)) z=z
 rw[Ring.mul_inverse_cancel _ ok];rfl
lemma exact_dual(J:E→L[ℝ]F)(ok:IsUnit (gram J))(z:F){b:ℝ}(bpos:0≤b)
 (dual:∀y:F,⟪y,z⟫_ℝ≤b*‖(J†) y‖):‖solve J z‖≤b:=by
 let y:=(Ring.inverse (gram J)) z
 have id:gram J y=z:=solves J ok z
 have he:=energy J y;rw[id] at he
 change ‖(J†) y‖≤b
 have h:=dual y
 by_cases n:‖(J†) y‖=0
 · simpa only[n] using bpos
 · exact (le_of_mul_le_mul_right (by nlinarith only[he,h] : ‖(J†) y‖*‖(J†) y‖≤b*‖(J†) y‖) (lt_of_le_of_ne (norm_nonneg _) (Ne.symm n)))
lemma norm_bound(J:E→L[ℝ]F){s:ℝ}(hs:0<s)(lower:∀y:F,s*‖y‖≤‖(J†) y‖):
 ‖solve J‖≤1/s:=by
 apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
 intro z
 apply exact_dual J (unit_of_coercive J hs lower) z (by positivity)
 intro y
 have m:=mul_le_mul_of_nonneg_right (lower y) (norm_nonneg z)
 have n:=real_inner_le_norm y z
 calc
  _ ≤ ‖y‖*‖z‖:=n
  _ ≤ (1/s*‖z‖)*‖(J†) y‖:=by
    field_simp [hs.ne'];nlinarith only[m]
variable {X:Type*}[TopologicalSpace X]
lemma cont {J:X→E→L[ℝ]F}(h:Continuous J)(units:∀x,IsUnit (gram (J x))):
 Continuous (fun x=>solve (J x)):=by
 have ha:Continuous (fun x=>(J x)†):= ContinuousLinearMap.adjoint.continuous.comp h
 have hg:Continuous (fun x=>gram (J x)):=h.clm_comp ha
 have hi:Continuous (fun x=>Ring.inverse (gram (J x))):=by
  apply continuous_iff_continuousAt.mpr;intro x
  have a:=NormedRing.inverse_continuousAt (units x).unit
  rw[(units x).unit_spec] at a
  exact ContinuousAt.comp (g:=Ring.inverse) (f:=fun z:X=>gram (J z)) a (hg.continuousAt (x:=x))
 exact ha.clm_comp hi
#print axioms cont
#print axioms norm_bound
end
end SphericalDesigns.CanonicalRight
