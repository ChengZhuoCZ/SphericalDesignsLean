import SphericalDesigns.Box954.TangentHilbert
import SphericalDesigns.Box954.ActualAngles954
import SphericalDesigns.Box954.AmbientFeatures
open scoped RealInnerProductSpace
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 750000
def oscDrop (t:ℕ):FullRows t→ₗ[ℝ]OscRows t where
 toFun:=restrictOsc t
 map_add' _ _:=rfl
 map_smul' _ _:=rfl
lemma oscContract(t:ℕ)(w:FullRows t):‖oscDrop t w‖≤‖w‖:=by
 apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
 rw[EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq,Fintype.sum_sigma,Fintype.sum_sigma]
 apply sum_le_sum;intro j _
 rw[Fintype.sum_sum_type]
 exact le_add_of_nonneg_left (sum_nonneg (fun _ _=>sq_nonneg _))
lemma order_of_axes(w:allowedMotion)(i:CloudVertex):
 vNorth (directionsOf w i.1) i.2=w.val (i,true) ∧ vEast (directionsOf w i.1) i.2=w.val (i,false):=by
 rcases i with ⟨j,a|b⟩ <;>exact ⟨rfl,rfl⟩
def linearVertex(q:chartCell)(i:CloudVertex):allowedMotion→ₗ[ℝ]Ambient where
 toFun w:=actualVelocity q (directionsOf w) i
 map_add' a b:=by
  ext k
  have cases:k=0 ∨ k=1 ∨ k=2:=by omega
  rcases cases with h|h|h <;>subst k <;>
   simp only[actualVelocity,(order_of_axes ..).1,(order_of_axes ..).2,chartSign_eq,
     tangentAt,axes3_zero,axes3_one,axes3_two,Submodule.coe_add,PiLp.add_apply] <;>ring
 map_smul' c a:=by
  ext k
  have cases:k=0 ∨ k=1 ∨ k=2:=by omega
  rcases cases with h|h|h <;>subst k <;>
   simp only[actualVelocity,(order_of_axes ..).1,(order_of_axes ..).2,chartSign_eq,
     tangentAt,axes3_zero,axes3_one,axes3_two,Submodule.coe_smul,PiLp.smul_apply,smul_eq_mul,
     RingHom.id_apply] <;>ring
def originalSeed(q:chartCell)(i:CloudVertex):Sphere2:=seed954 (globalOffset q) i
def directionJ {I:Type*} [Fintype I] (t:ℕ)(L:I→allowedMotion→ₗ[ℝ]FullRows t):allowedMotion→ₗ[ℝ]OscRows t:=(oscDrop t).comp (∑i,L i)
def observeRows {I:Type*} [Fintype I] (t:ℕ)(A:I→FullRows t):OscRows t:=oscDrop t (∑i,A i)
def linearNode (q:chartCell)(i:CloudVertex):allowedMotion→ₗ[ℝ]FullRows 953:=(trueLinear 953 (originalSeed q i)).toLinearMap.comp (linearVertex q i)
/-- Derivative of all the original ordered harmonic tests in the actual
allowed Hilbert motion. No candidate numeric Gram or presumed rank enters. -/
def actualJ(q:chartCell):allowedMotion→ₗ[ℝ]OscRows 953:=
 directionJ 953 (linearNode q)
lemma total_power(q:chartCell)(w:allowedMotion):
 (∑i:CloudVertex,(954*‖linearVertex q i w‖)^2)=‖w‖^2:=by
 have h(i:CloudVertex):(954*‖linearVertex q i w‖)^2=w.val (i,true)^2+w.val (i,false)^2:=by
  change (954*‖tangentAt _ _ (chartSign i.1 _) _‖)^2=_
  rw[tangent_norm,←sq_abs (chartSign i.1 _),chartSign_abs,sq_abs,(order_of_axes ..).1,(order_of_axes ..).2]
 simp_rw[h]
 change _=‖w.val‖^2
 rw[EuclideanSpace.norm_sq_eq,Fintype.sum_prod_type]
 simp only[Fintype.sum_bool,Real.norm_eq_abs,sq_abs]
def oscValue(q:chartCell)(w:allowedMotion):OscRows 953:=
 observeRows 953 (fun i:CloudVertex=>scaledRows 953 (actualPoint q (directionsOf w) i))
def seedValue(q:chartCell):OscRows 953:=observeRows 953 (fun i:CloudVertex=>scaledRows 953 (originalSeed q i))
private theorem generic_taylor {I:Type*}[Fintype I](t:ℕ)(A B:I→FullRows t)
 (L:I→allowedMotion→ₗ[ℝ]FullRows t)(v:allowedMotion)(c:ℝ)(r:I→ℝ)
 (per:∀i,‖A i-B i-L i v‖≤c*r i):
 ‖observeRows t A-observeRows t B-directionJ t L v‖ ≤ c*(∑i,r i):=by
  unfold observeRows directionJ
  rw[LinearMap.comp_apply]
  rw[←map_sub,←map_sub,LinearMap.sum_apply,←sum_sub_distrib,←sum_sub_distrib]
  exact (oscContract t _).trans ((norm_sum_le _ _).trans ((sum_le_sum (fun i _=>per i)).trans_eq (Finset.mul_sum ..).symm))
/-- The same exact cloud as in the nonlinear latitude equation, not a
separate Taylor model. The radius Hessian is independent of the 910116 nodes. -/
theorem physical_taylor(q:chartCell)(w:allowedMotion):
 ‖oscValue q w-seedValue q-actualJ q w‖≤sqrt 3/8*‖w‖^2:=by
 let A(i:CloudVertex):=scaledRows 953 (actualPoint q (directionsOf w) i)
 let B(i:CloudVertex):=scaledRows 953 (originalSeed q i)
 let df (i:CloudVertex):=trueLinear 953 (originalSeed q i) (linearVertex q i w)
 have node(i:CloudVertex):‖A i-B i-df i‖≤sqrt 3/8*(954*‖linearVertex q i w‖)^2:=by
  simpa only[Nat.cast_ofNat,show (953:ℝ)+1=954 by norm_num] using
    linear_taylor 953 (originalSeed q i) (linearVertex q i w) (actualOrtho q (directionsOf w) i)
 have big:=generic_taylor 953 A B (linearNode q) w (sqrt 3/8)
   (fun i=>(954*‖linearVertex q i w‖)^2) node
 rw[total_power] at big
 unfold oscValue seedValue actualJ
 exact big
#print axioms actualJ
#print axioms physical_taylor
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
