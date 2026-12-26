import SphericalDesigns.Box954.OnePhysicalMotion
import SphericalDesigns.Box954.PhysicalContinuity
import SphericalDesigns.PolarGeometry
open scoped RealInnerProductSpace
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open SphericalDesigns.Polar Real Finset
noncomputable section
set_option maxHeartbeats 1200000
def south(θ φ:ℝ):Ambient:=axes3 (cos θ*cos φ) (cos θ*sin φ) (-sin θ)
def east(φ:ℝ):Ambient:=axes3 (-sin φ) (cos φ) 0
private lemma prod3(x y w X Y W:ℝ):
 ⟪axes3 x y w,axes3 X Y W⟫=x*X+y*Y+w*W:=by
 rw[EuclideanSpace.inner_eq_star_dotProduct]
 simp only[dotProduct,Fin.sum_univ_three,Pi.star_apply,star_trivial];change X*x+Y*y+W*w=_;ring
lemma tangent_orth(θ φ:ℝ):⟪(latlon θ φ).val,south θ φ⟫=0 ∧
 ⟪(latlon θ φ).val,east φ⟫=0 ∧ ⟪south θ φ,east φ⟫=0 ∧
 ⟪south θ φ,south θ φ⟫=1 ∧ ⟪east φ,east φ⟫=1:=by
 simp only[latlon,south,east,prod3]
 have a:=sin_sq_add_cos_sq φ;have b:=sin_sq_add_cos_sq θ
 refine ⟨?_,?_,?_,?_,?_⟩
 · linear_combination (sin θ*cos θ)*a
 · ring
 · ring
 · linear_combination (cos θ)^2*a+b
 · linear_combination a
def tangent(θ φ u v:ℝ):Ambient:=(u/954)•south θ φ+(v/954)•east φ
lemma xy_orth(θ φ u v:ℝ):⟪(latlon θ φ).val,tangent θ φ u v⟫=0:=by
 have a:=tangent_orth θ φ
 simp only[tangent,inner_add_right,real_inner_smul_right,a.1,a.2.1,mul_zero,add_zero]
lemma xy_length_sq(θ φ u v:ℝ):(954*‖tangent θ φ u v‖)^2=u^2+v^2:=by
 have ⟨_,_,se,ss,ee⟩:=tangent_orth θ φ
 have es:⟪east φ,south θ φ⟫=0:=(real_inner_comm ..).trans se
 rw[mul_pow,←real_inner_self_eq_norm_sq];unfold tangent
 simp only[inner_add_left,inner_add_right,real_inner_smul_left,real_inner_smul_right,ss,se,es,ee];ring
lemma xy_vertical(θ φ u v:ℝ):tangent θ φ u v 2 = -(u/954)*sin θ:=by
 change (u/954)*(-sin θ)+(v/954)*0=_;ring
lemma xy_length(θ φ u v:ℝ):‖tangent θ φ u v‖=sqrt (u^2+v^2)/954:=by
 have h:=xy_length_sq θ φ u v
 have z:=congrArg Real.sqrt h
 rw[Real.sqrt_sq (mul_nonneg (by norm_num : (0:ℝ)≤954) (norm_nonneg _))] at z
 linarith only[z]
/-- Parametrize each actual polygon's physical tangent vector from the same
two component arrays, with no auxiliary existential certificate for its size. -/
def physicalRing{N:ℕ}(θ:ℝ)(φ u v:Fin N→ℝ)(zero:∑i,u i=0):Ring N θ where
 p i:=latlon θ (φ i)
 w i:=tangent θ (φ i) (u i) (v i)
 orth i:=xy_orth ..;height _:=rfl
 u:=u;vertical i:=xy_vertical ..
 component i:=by
   apply (sq_le_sq₀ (abs_nonneg _) (mul_nonneg (by norm_num) (norm_nonneg _))).mp
   rw[sq_abs,xy_length_sq];linarith only[sq_nonneg (v i)]
 mean:=zero
theorem physicalRing_power{N:ℕ}(θ:ℝ)(φ u v:Fin N→ℝ)(z:∑i,u i=0):
 (physicalRing θ φ u v z).power=∑i,(u i^2+v i^2):=by
 unfold Ring.power;apply sum_congr rfl;intro i _;exact xy_length_sq ..
theorem physicalRing_delta{N:ℕ}(θ:ℝ)(φ u v:Fin N→ℝ)(z:∑i,u i=0)(i:Fin N):
 (physicalRing θ φ u v z).δ i=954*(latitudeAfter 954 θ (u i) (v i)-θ):=by
 unfold Ring.δ latitudeAfter;congr 3
 change cos ‖tangent θ (φ i) (u i) (v i)‖*cos θ+Real.sinc ‖tangent θ (φ i) (u i) (v i)‖*tangent θ (φ i) (u i) (v i) 2=_
 rw[xy_length,xy_vertical];ring
/-- Actual geometric reflection, not an equality of masses at opposite
sites. At the south site outward meridional velocity has the opposite sign
and both split-ring labels swap. -/
theorem latitudeAfter_mirror(L θ u v:ℝ):
 latitudeAfter L (π-θ) (-u) v=π-latitudeAfter L θ u v:=by
 unfold latitudeAfter
 simp only[cos_pi_sub,sin_pi_sub,neg_sq]
 rw[←Real.arccos_neg];congr 1;ring
#print axioms latitudeAfter_mirror
#print axioms physicalRing_power
#print axioms physicalRing_delta
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
