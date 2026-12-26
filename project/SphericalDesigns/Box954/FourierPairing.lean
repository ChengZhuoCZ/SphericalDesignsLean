import SphericalDesigns.Box954.DirectionalRead
import SphericalDesigns.Box954.CanonicalDifferential
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped RealInnerProductSpace ComplexConjugate
noncomputable section
def complexTest{t:ℕ}(y:OscRows t)(d:Fin t)(m:Fin (d.val+1)):ℂ:=⟨y ⟨d,m,false⟩,y ⟨d,m,true⟩⟩
lemma readMode(t:ℕ)(x:FullRows t)(d:Fin t)(m:Fin (d.val+1)):
 toMode t d m x=⟨x ⟨d,.inr ⟨m,false⟩⟩,x ⟨d,.inr ⟨m,true⟩⟩⟩:=by
 change ((x ⟨d,.inr ⟨m,false⟩⟩:ℝ):ℂ)+Complex.I*((x ⟨d,.inr ⟨m,true⟩⟩:ℝ):ℂ)=_
 apply Complex.ext <;>simp
/-- No sqrt(2) gain/loss from switching the real sine and cosine columns
to one complex test; the norm is preserved exactly. -/
theorem test_norm(t:ℕ)(y:OscRows t):‖y‖^2=∑d,∑m,‖complexTest y d m‖^2:=by
 rw[EuclideanSpace.norm_sq_eq,Fintype.sum_sigma]
 apply sum_congr rfl;intro d _
 rw[Fintype.sum_prod_type];apply sum_congr rfl;intro m _
 simp only[Fintype.sum_bool,Real.norm_eq_abs,sq_abs,Complex.sq_norm,Complex.normSq_apply,complexTest]
 ring
theorem actual_pair_modes(t:ℕ)(y:OscRows t)(x:FullRows t):
 ⟪y,oscDrop t x⟫=∑d,∑m,((conj (complexTest y d m))*toMode t d m x).re:=by
 rw[EuclideanSpace.inner_eq_star_dotProduct];unfold dotProduct
 simp only[Pi.star_apply,star_trivial,Fintype.sum_sigma]
 apply sum_congr rfl;intro d _
 rw[Fintype.sum_prod_type];apply sum_congr rfl;intro m _
 rw[readMode];simp only[Fintype.sum_bool,complexTest,Complex.mul_re,Complex.conj_re,Complex.conj_im,
   oscDrop,LinearMap.coe_mk,AddHom.coe_mk,restrictOsc,PiLp.toLp_apply]
 change x ⟨d,.inr ⟨m,true⟩⟩*y ⟨d,m,true⟩+x ⟨d,.inr ⟨m,false⟩⟩*y ⟨d,m,false⟩ = _
 ring
#print axioms actual_pair_modes
#print axioms test_norm
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
