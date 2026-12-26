import SphericalDesigns.Box954.PhysicalAdjoint
import SphericalDesigns.Box954.DirectionalRead
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
def vertexTheta(q:chartCell)(i:CloudVertex):ℝ:=phi i.1 (chartSign i.1 (globalOffset q i.1 i.2))
def vertexAz(i:CloudVertex):ℝ:=originalLongitude i.1 i.2
lemma vertexNonpolar(q:chartCell)(i:CloudVertex):sin (vertexTheta q i)≠0:=by
 have h:=true_clear i.1 (x:=chartSign i.1 (globalOffset q i.1 i.2))
   (le_trans (le_of_eq (chartSign_abs ..)) (canonical_band q i.1 i.2))
 apply ne_of_gt (sin_pos_of_pos_of_lt_pi ?_ ?_) <;>unfold vertexTheta <;>linarith only[h.1,h.2]
lemma tangent_frame(θ φ u v:ℝ):tangentAt θ φ u v=(u/954)•south θ φ+(v/954)•east φ:=by
 ext k
 have h:k=0 ∨ k=1 ∨ k=2:=by omega
 rcases h with e|e|e <;>subst k <;>
 simp only[tangentAt,south,east,axes3_zero,axes3_one,axes3_two,PiLp.add_apply,PiLp.smul_apply,smul_eq_mul] <;>ring
lemma basisNorth(q:chartCell)(i:CloudVertex):dirUnit q i true=(localSourceSign i.1/954)•south (vertexTheta q i) (vertexAz i):=by
 simp only[dirUnit,if_true,tangent_frame,zero_div,zero_smul,add_zero,vertexTheta,vertexAz]
lemma basisEast(q:chartCell)(i:CloudVertex):dirUnit q i false=(1/954:ℝ)•east (vertexAz i):=by
 simp only[dirUnit,Bool.false_eq_true,if_false,tangent_frame,zero_div,zero_smul,zero_add,vertexAz]
private lemma scaled_columns (t:ℕ)(d:Fin t)(m:Fin (d.val+1))(θ φ u v:ℝ)
 (nz:sin θ≠0)(p:Sphere2)(A B:Ambient)
 (hp:p=latlon θ φ)(ha:A=u•south θ φ)(hb:B=v•east φ):
 toMode t d m (trueLinear t p A)=
  u • (((realModeNorm (m.val+1)*northCol (m.val+1) (d.val+1-(m.val+1)) θ:ℝ):ℂ)*phase (m.val+1) φ) ∧
 toMode t d m (trueLinear t p B)=
  v • (((realModeNorm (m.val+1)*eastCol (m.val+1) (d.val+1-(m.val+1)) θ:ℝ):ℂ)*Complex.I*phase (m.val+1) φ):=by
 subst p;subst A;subst B
 simp only[map_smul,true_north_read t d m θ φ,true_east_read t d m θ φ nz,and_self]
theorem true_polar_column(q:chartCell)(i:CloudVertex)(d:Fin 953)(m:Fin (d.val+1)):
 let a:=m.val+1;let b:=d.val+1-a
 toMode 953 d m (trueLinear 953 (originalSeed q i) (dirUnit q i true))=
 (localSourceSign i.1/954:ℝ) • (((realModeNorm a*northCol a b (vertexTheta q i):ℝ):ℂ)*phase a (vertexAz i)) ∧
 toMode 953 d m (trueLinear 953 (originalSeed q i) (dirUnit q i false))=
 (1/954:ℝ) • (((realModeNorm a*eastCol a b (vertexTheta q i):ℝ):ℂ)*Complex.I*phase a (vertexAz i)):=by
 exact scaled_columns 953 d m (vertexTheta q i) (vertexAz i) (localSourceSign i.1/954) (1/954)
   (vertexNonpolar q i) (originalSeed q i) (dirUnit q i true) (dirUnit q i false) rfl
   (basisNorth q i) (basisEast q i)
#print axioms true_polar_column
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
