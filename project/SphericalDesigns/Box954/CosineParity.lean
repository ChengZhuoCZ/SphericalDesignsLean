import SphericalDesigns.Box954.FieldObservable
import SphericalDesigns.LatitudeRealProjection
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 500000
def angleStage (k:ℤ)(j:Fin 504):ℂ:=
 Complex.exp (I*(((k:ℝ)*physicalAngle j.val:ℝ):ℂ))
def resting (k:ℤ)(a:Fin 504→ℝ):ℝ:=
 (∑j:Fin 504,angleStage k j*((a j:ℂ)*(Real.cos (((k:ℝ)/954)/2):ℂ))).re
lemma step_re(k:ℤ)(j:Fin 504):(angleStage k j).re=Real.cos ((k:ℝ)*physicalAngle j.val):=by
 unfold angleStage;rw[Complex.exp_re];simp only[Complex.mul_re,Complex.mul_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,mul_zero,one_mul,zero_add,add_zero,Real.exp_zero]
lemma resting_re(k:ℤ)(a:Fin 504→ℝ):
 resting k a=∑j:Fin 504,Real.cos ((k:ℝ)*physicalAngle j.val)*(a j*Real.cos (((k:ℝ)/954)/2)):=by
 rw[resting,Complex.re_sum]
 apply sum_congr rfl;intro j _
 rw[←Complex.ofReal_mul,Complex.re_mul_ofReal,step_re]
lemma resting_even(k:ℤ)(a:Fin 504→ℝ):resting (-k) a=resting k a:=by
 simp only[resting_re,Int.cast_neg,neg_mul,neg_div,Real.cos_neg]
lemma proj_coord(k:ℤ)(j:Fin 504)(X Y:ℂ):
 momentRead (1/2) (954*physicalAngle j.val) ((k:ℝ)/954) X Y=
 angleStage k j*(I*(((k:ℝ)/954:ℝ):ℂ)*linFrequency (1/2) ((k:ℝ)/954) X Y):=by
 unfold momentRead angleStage
 rw[show ((k:ℝ)/954)*(954*physicalAngle j.val)=(k:ℝ)*physicalAngle j.val by ring,mul_assoc]
lemma observable_even(k:ℤ)(f:Bool→Fin 504→ℝ):physObs (-k) f=physObs k f:=by
 unfold physObs;apply sum_congr rfl;intro j _
 have r:=congrArg Complex.re (conjugate_read (1/2) (954*physicalAngle j.val) ((k:ℝ)/954) ((f true j:ℝ):ℂ) ((f false j:ℝ):ℂ))
 rw[Complex.conj_re,Complex.conj_ofReal,Complex.conj_ofReal,proj_coord] at r
 have n:-(k:ℝ)/954=(((-k):ℤ):ℝ)/954:=by push_cast;rfl
 rw[←neg_div,n,proj_coord] at r
 exact r
#print axioms observable_even
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
