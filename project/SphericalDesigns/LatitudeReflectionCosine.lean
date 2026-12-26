import SphericalDesigns.LatitudeReflectionMode
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex SphericalDesigns.Construction.BoxFFT
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 600000
lemma reflect_lin(r u X Y:ℝ):
   conj ((I*(u:ℂ))*linFrequency r u (X:ℂ) (Y:ℂ))=
    (I*(u:ℂ))*reflected r u (X:ℂ) (Y:ℂ):=by
 unfold linFrequency reflected
 simp only[map_mul,map_add,map_div₀,Complex.conj_ofReal,Complex.conj_I];ring
/-- A physical real cosine read is unchanged by transfer from exterior
label -p-1 to p using the true half-step phase. This is not an
identity of complex exponential moments: reflection conjugates them. -/
theorem sphere_reflection(r u h X Y x p:ℝ)
 (step:h*u/2=π*x):
 let out:=-(h*(p+1/4))
 let mid:=h*(p+3/4)
 (exp (I*((u*out:ℝ):ℂ))*(I*(u:ℂ))*linFrequency r u (X:ℂ) (Y:ℂ)).re =
 (exp (I*((u*mid:ℝ):ℂ))*(I*(u:ℂ))*phiP x*reflected r u (X:ℂ) (Y:ℂ)).re:=by
 dsimp only
 have E:conj (exp (I*((u*(-(h*(p+1/4))):ℝ):ℂ)))=
  exp (I*((u*(h*(p+3/4)):ℝ):ℂ))*phiP x:=by
   rw[←Complex.exp_conj];unfold phiP;rw[←Complex.exp_add]
   congr 1;simp only[map_mul,Complex.conj_I,Complex.conj_ofReal]
   have hh:=congrArg ((↑):ℝ→ℂ) step;push_cast at hh ⊢
   linear_combination -I*hh
 rw[show ∀a b c:ℂ,a*b*c=a*(b*c) from fun a b c=>mul_assoc ..,
   ←Complex.conj_re (Complex.exp _ * ((I*(u:ℂ))*linFrequency r u (X:ℂ) (Y:ℂ)))]
 rw[map_mul,E,reflect_lin];congr 1;ring
end
end SphericalDesigns.Construction.Latitude.Kernel
