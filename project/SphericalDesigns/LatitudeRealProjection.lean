import SphericalDesigns.LatitudeReflectionMode
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Finset
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 450000
/-- Linear field contribution to the TRUE exponential test, before the
final real part is taken. X and Y are scalar coordinate words, not locations. -/
def momentRead (r θ u:ℝ)(X Y:ℂ):ℂ:=
 Complex.exp (I*((u*θ:ℝ):ℂ))*(I*(u:ℂ))*linFrequency r u X Y
theorem conjugate_read(r θ u:ℝ)(X Y:ℂ):
 conj (momentRead r θ (-u) X Y)=momentRead r θ u (conj X) (conj Y):=by
 have ex:conj (Complex.exp (I*(((-u)*θ:ℝ):ℂ)))=Complex.exp (I*((u*θ:ℝ):ℂ)):=by
  rw[←Complex.exp_conj,map_mul,Complex.conj_I,Complex.conj_ofReal];congr 1;push_cast;ring
 unfold momentRead
 rw[map_mul,map_mul,ex,map_mul,Complex.conj_I,Complex.conj_ofReal,Complex.ofReal_neg,neg_mul_neg]
 unfold linFrequency
 rw[map_add,map_mul,map_mul,map_div₀,map_mul,Complex.conj_I]
 simp only[Complex.conj_ofReal,mul_neg,Real.sin_neg,Real.cos_neg,Complex.ofReal_neg,map_neg,Complex.conj_ofReal,neg_mul_neg];ring
lemma read_add(r θ u:ℝ)(X Y V W:ℂ):
 momentRead r θ u (X+V) (Y+W)=momentRead r θ u X Y+momentRead r θ u V W:=by
 unfold momentRead linFrequency;ring
lemma read_scale(r θ u:ℝ)(z X Y:ℂ):
 momentRead r θ u (z*X) (z*Y)=z*momentRead r θ u X Y:=by
 unfold momentRead linFrequency;ring
private lemma double_real(z:ℂ):2*(z.re:ℂ)=z+conj z:=by
 apply Complex.ext <;>simp[Complex.mul_re,Complex.mul_im,two_mul]
/-- Real-coordinate projection commutes with the cosine observable after
symmetrizing the two actual integer tests k and -k. In particular we do not
require an approximation of a Fourier coefficient's imaginary part to be zero. -/
theorem real_projection(r θ u:ℝ)(X Y:ℂ):
 2*(momentRead r θ u (X.re:ℂ) (Y.re:ℂ)).re=
 (momentRead r θ u X Y).re+(momentRead r θ (-u) X Y).re:=by
 have p:=read_scale r θ u 2 (X.re:ℂ) (Y.re:ℂ)
 rw[double_real,double_real,read_add,←conjugate_read] at p
 have h:=congrArg Complex.re p
 simp [Complex.mul_re] at h
 exact h.symm
/-- Simultaneously for all original exterior and interior sites. The two
signs must refer to exactly the same array of fields and physical sites. -/
theorem all_real_projection {ι:Type*}[Fintype ι](r u:ℝ)(θ:ι→ℝ)(X Y:ι→ℂ):
 2*∑j:ι,(momentRead r (θ j) u ((X j).re:ℂ) ((Y j).re:ℂ)).re=
 (∑j:ι,momentRead r (θ j) u (X j) (Y j)).re+
 (∑j:ι,momentRead r (θ j) (-u) (X j) (Y j)).re:=by
 rw[Finset.mul_sum];simp_rw[real_projection,Finset.sum_add_distrib,Complex.re_sum]
#print axioms all_real_projection
end
end SphericalDesigns.Construction.Latitude.Kernel
