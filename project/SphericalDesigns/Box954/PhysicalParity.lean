import SphericalDesigns.LatitudeMotionPowers
import SphericalDesigns.LatitudePolynomial.Defs
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset
noncomputable section
set_option maxHeartbeats 550000
lemma flip_pow (n:ℕ)(u:ℝ):(-u)^n=(-1:ℝ)^n*u^n:=by
 rw[←mul_pow,neg_one_mul]
lemma origin_flip (n:ℕ)(z v:ℝ):
 originLinear n (-z) v=(-1:ℝ)^n*originLinear n z v:=by
 unfold originLinear;by_cases h:Even n
 · simp only[if_pos h,h.neg_one_pow,one_mul]
 · simp only[if_neg h,(Nat.not_even_iff_odd.mp h).neg_one_pow];ring
lemma moment_flip(n:ℕ)(z s:ℝ):
 rawMoment n (-z) s=(-1:ℝ)^n*rawMoment n z s:=by
 unfold rawMoment
 rw[show -z+s= -(z-s) by ring,show -z-s= -(z+s) by ring,flip_pow n (z-s),flip_pow n (z+s)]
 ring
lemma perturb_flip {I:Type*}[Fintype I] (n:ℕ)(u:ℝ)(f:I→ℝ):
 motionNumer n (-u) (fun i=> -f i)=(-1:ℝ)^n*motionNumer n u f:=by
 unfold motionNumer;rw[mul_sum];apply sum_congr rfl;intro i _
 rw[show -u+ -f i= -(u+f i) by ring,flip_pow n (u+f i),flip_pow n u];ring
/-- Outward coordinates at the southern pole reverse the common shift and
exchange the two rings. There is no assumption on their cardinalities or their
individual displacements. This is the phase used by the reflected K table. -/
theorem source_flip {I J:Type*}[Fintype I][Fintype J](n:ℕ)(z s v m:ℝ)(f:I→ℝ)(g:J→ℝ):
 m*(rawMoment n (-z) s-originLinear n (-z) v)+
  (motionNumer n (-z+s) (fun j=> -g j)+motionNumer n (-z-s) (fun i=> -f i))/(n.factorial:ℝ)=
 (-1:ℝ)^n*(m*(rawMoment n z s-originLinear n z v)+
  (motionNumer n (z+s) f+motionNumer n (z-s) g)/(n.factorial:ℝ)):=by
 rw[moment_flip,origin_flip,show -z+s= -(z-s) by ring,show -z-s= -(z+s) by ring,perturb_flip,perturb_flip]
 ring
#print axioms source_flip
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
