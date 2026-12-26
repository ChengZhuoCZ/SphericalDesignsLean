import SphericalDesigns.Box954.CanonicalDifferential
import SphericalDesigns.Box954.CenteredMotion
import Mathlib.Analysis.InnerProductSpace.Adjoint
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped RealInnerProductSpace InnerProduct
noncomputable section
def dirUnit (q:chartCell)(i:CloudVertex)(c:Bool):Ambient:=
 let th:=phi i.1 (chartSign i.1 (globalOffset q i.1 i.2))
 let ph:=originalLongitude i.1 i.2
 if c then tangentAt th ph (localSourceSign i.1) 0 else tangentAt th ph 0 1
lemma decomposed(q:chartCell)(i:CloudVertex)(v:allowedMotion):
 linearVertex q i v=v.val (i,true) • dirUnit q i true + v.val (i,false) • dirUnit q i false:=by
  ext k
  have cases:k=0 ∨ k=1 ∨ k=2:=by omega
  rcases cases with h|h|h <;>subst k <;>
   simp only[linearVertex,LinearMap.coe_mk,AddHom.coe_mk,actualVelocity,(order_of_axes ..).1,
     (order_of_axes ..).2,chartSign_eq,dirUnit,if_true,if_false,Bool.false_eq_true,
     tangentAt,axes3_zero,axes3_one,axes3_two,PiLp.smul_apply,PiLp.add_apply,smul_eq_mul] <;>ring
def rawProbe(q:chartCell)(y:OscRows 953)(i:CloudVertex×Bool):ℝ:=
 ⟪y,oscDrop 953 (trueLinear 953 (originalSeed q i.1) (dirUnit q i.1 i.2))⟫
private theorem testSum {I:Type*}[Fintype I](t:ℕ)(L:I→allowedMotion→ₗ[ℝ]FullRows t)(v:allowedMotion)(y:OscRows t):
 ⟪y,directionJ t L v⟫=∑i,⟪y,oscDrop t (L i v)⟫:=by
  unfold directionJ;rw[LinearMap.comp_apply,LinearMap.sum_apply,map_sum,inner_sum]
theorem physical_pair(q:chartCell)(y:OscRows 953)(v:allowedMotion):
 ⟪y,actualJ q v⟫=⟪centeredField (rawProbe q y),v⟫:=by
 rw[centered_pair,actualJ,testSum]
 apply sum_congr rfl;intro i _
 simp only[linearNode,LinearMap.comp_apply,ContinuousLinearMap.coe_coe,decomposed,map_add,map_smul,
   inner_add_right,real_inner_smul_right,rawProbe]
/-- Squared norm of the adjoint equals the actual directional frame on the
original two polygons, with the meridian mean removed separately and all
east components retained. No harmonic-frame inequality is assumed. -/
theorem adjoint_centered(q:chartCell)(y:OscRows 953):
 (((actualJ q).toContinuousLinearMap)†) y = centeredField (rawProbe q y):=by
 apply ext_inner_right ℝ
 intro v
 rw[ContinuousLinearMap.adjoint_inner_left];exact physical_pair q y v
theorem true_frame_identity(q:chartCell)(y:OscRows 953):
 ‖(((actualJ q).toContinuousLinearMap)†) y‖^2=
 ∑i:CloudVertex,((rawProbe q y (i,true)-fieldMean (rawProbe q y) i.1 i.2)^2+rawProbe q y (i,false)^2):=by
 rw[adjoint_centered,centered_power]
#print axioms true_frame_identity
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
