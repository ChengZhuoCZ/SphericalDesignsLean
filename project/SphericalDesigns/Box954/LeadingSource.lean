import SphericalDesigns.Box954.SourceFourier
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
def spin(s:ℝ):ℂ:=Complex.exp (2*(π:ℂ)*(s:ℂ)*Complex.I)
lemma spin0:spin 0=1:=by simp [spin]
lemma spinQuarter:spin (1/4)=Complex.I:=by
 unfold spin;convert Complex.exp_pi_div_two_mul_I using 2 <;>push_cast <;>ring
lemma spinHalf(s:ℝ):spin (s+1/2)= -spin s:=by
 unfold spin
 have h:2*(π:ℂ)*((s+1/2:ℝ):ℂ)*Complex.I=2*(π:ℂ)*s*Complex.I+(π:ℂ)*Complex.I:=by push_cast;ring
 rw[h,Complex.exp_add,Complex.exp_pi_mul_I,mul_neg_one]
lemma resonant_phase(n:ℕ)(hn:0<n)(s:ℝ):phase n (anchorAngle n s)=spin s:=by
 unfold phase anchorAngle spin
 apply congrArg Complex.exp;push_cast
 have hz:(n:ℂ)≠0:=by exact_mod_cast hn.ne'
 field_simp [hz]
 <;>ring
def radialInitial(n k:ℕ)(θ:ℝ):ℝ:=(n:ℝ)*realModeNorm n*radialCol n k θ
lemma equal_mass_resonance (n k:ℕ)(p:0<n)(θ s:ℝ):
 sparseSource n n k θ s=(radialInitial n k θ:ℂ)*spin s:=by
 simp only[sparseSource,if_neg p.ne',dvd_refl,if_true,measured_latlon,resonant_phase n p,radialInitial]
 push_cast;ring
/-- The north leading test is real while the south leading test is imaginary.
For a staggered pair the radial data are subtracted *before* taking a norm. -/
theorem true_leading_pair(n k:ℕ)(p:0<n)(θ η:ℝ)(j:Fin 504):
 sparseSource n n k θ (phaseA j)+sparseSource n n k η (phaseB j)=
 ((radialInitial n k θ-radialInitial n k η:ℝ):ℂ)*(if j.val<252 then 1 else Complex.I):=by
 simp only[equal_mass_resonance n k p,phaseB,spinHalf,phaseA,apply_ite spin,spin0,spinQuarter,Complex.ofReal_sub]
 ring
#print axioms true_leading_pair
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
