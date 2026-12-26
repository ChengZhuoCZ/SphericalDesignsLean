import SphericalDesigns.Box954.OnePhysicalMotion
import SphericalDesigns.PolarGeometry
open scoped RealInnerProductSpace
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000
def tangentAt(θ φ u v:ℝ):Ambient := axes3
 ((u/954)*cos θ*cos φ-(v/954)*sin φ)
 ((u/954)*cos θ*sin φ+(v/954)*cos φ) (-(u/954)*sin θ)
lemma tangent_normal(θ φ u v:ℝ):⟪(latlon θ φ).val,tangentAt θ φ u v⟫=0:=by
 rw[EuclideanSpace.inner_eq_star_dotProduct];unfold dotProduct;rw[Fin.sum_univ_three]
 simp only[latlon,tangentAt,Pi.star_apply,star_trivial,axes3_zero,axes3_one,axes3_two]
 change (u/954*cos θ*cos φ-v/954*sin φ)*(sin θ*cos φ)+
   (u/954*cos θ*sin φ+v/954*cos φ)*(sin θ*sin φ)+(-(u/954)*sin θ)*cos θ=0
 linear_combination ((u/954)*sin θ*cos θ)*(Real.sin_sq_add_cos_sq φ)
lemma tangent_norm(θ φ u v:ℝ):(954*‖tangentAt θ φ u v‖)^2=u^2+v^2:=by
 rw[mul_pow,EuclideanSpace.norm_sq_eq,Fin.sum_univ_three]
 simp only[tangentAt,axes3_zero,axes3_one,axes3_two,Real.norm_eq_abs,sq_abs]
 linear_combination ((u*cos θ)^2+v^2)*(Real.sin_sq_add_cos_sq φ)+u^2*(Real.sin_sq_add_cos_sq θ)
def geometricRing{N:ℕ}(θ:ℝ)(φ u v:Fin N→ℝ)(mean:∑i,u i=0):Ring N θ where
 p:=fun i=>latlon θ (φ i)
 w:=fun i=>tangentAt θ (φ i) (u i) (v i)
 orth:=fun i=>tangent_normal .. 
 height:=fun _=>rfl
 u:=u
 vertical:=fun _=>rfl
 component:=fun i=>by
   have b:=tangent_norm θ (φ i) (u i) (v i)
   apply (sq_le_sq₀ (abs_nonneg _) (mul_nonneg (by norm_num) (norm_nonneg _))).mp
   rw[sq_abs,b];linarith only[sq_nonneg (v i)]
 mean:=mean
theorem geometric_power{N:ℕ}(θ:ℝ)(φ u v:Fin N→ℝ)(mean:∑i,u i=0):
 (geometricRing θ φ u v mean).power=∑i,((u i)^2+(v i)^2):=by
 unfold Ring.power Ring.R;apply sum_congr rfl;intro i _;exact tangent_norm ..
lemma continuous_axes3 {T:Type*}[TopologicalSpace T]{x y z:T→ℝ}(a:Continuous x)(b:Continuous y)(c:Continuous z):
 Continuous (fun q=>axes3 (x q) (y q) (z q)):=by
 apply (PiLp.continuous_toLp 2 (fun _:Fin 3=>ℝ)).comp
 apply continuous_pi;intro i;fin_cases i
 · exact a
 · exact b
 · exact c
theorem continuous_tangent {T:Type*}[TopologicalSpace T]{t f u v:T→ℝ}
 (a:Continuous t)(b:Continuous f)(c:Continuous u)(d:Continuous v):
 Continuous (fun q=>tangentAt (t q) (f q) (u q) (v q)):=by
 apply continuous_axes3 <;> fun_prop (disch:=assumption)
#print axioms geometric_power
#print axioms continuous_tangent
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
