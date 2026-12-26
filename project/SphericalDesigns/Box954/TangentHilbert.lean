import SphericalDesigns.Box954.CanonicalVertices
import SphericalDesigns.TrueMotionBounds
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real
noncomputable section
abbrev AmbientMotion := EuclideanSpace ℝ (CloudVertex×Bool)
/-- The two coordinate meridian means per ring-pair vanish separately. No
condition at all is imposed on the east directions. This is the actual
finite Hilbert space in which the nonzonal right inverse must land. -/
def allowedMotion : Submodule ℝ AmbientMotion where
 carrier:={w|∀ j:Fin 504,
     (∑i:Fin (firstSize j),w (⟨j,Sum.inl i⟩,true))=0 ∧
     (∑i:Fin (secondSize j),w (⟨j,Sum.inr i⟩,true))=0}
 zero_mem':=by intro j;simp
 add_mem':=by
  intro x y hx hy j
  rcases hx j with ⟨xa,xb⟩;rcases hy j with ⟨ya,yb⟩
  constructor <;>simp only[PiLp.add_apply,sum_add_distrib,xa,ya,xb,yb,zero_add]
 smul_mem':=by
  intro c x h j;rcases h j with ⟨ha,hb⟩
  constructor <;>simp only[PiLp.smul_apply,smul_eq_mul,←Finset.mul_sum,ha,hb,mul_zero]
def directionsOf (w:allowedMotion) (j:Fin 504):LocalDirections j where
 an i:=w.val (⟨j,Sum.inl i⟩,true)
 ae i:=w.val (⟨j,Sum.inl i⟩,false)
 bn i:=w.val (⟨j,Sum.inr i⟩,true)
 be i:=w.val (⟨j,Sum.inr i⟩,false)
 zeroA:=(w.property j).1
 zeroB:=(w.property j).2
theorem energy_is_true_norm(w:allowedMotion):
 (∑ j:Fin 504,(directionsOf w j).energy)=‖w‖^2:=by
 change _=‖w.val‖^2
 rw[EuclideanSpace.norm_sq_eq,Fintype.sum_prod_type]
 simp only[Fintype.sum_bool,Real.norm_eq_abs,sq_abs,Fintype.sum_sigma,Fintype.sum_sum_type]
 rfl
theorem continuous_motion_coord(i:CloudVertex)(c:Bool):
 Continuous (fun w:allowedMotion=>w.val (i,c)):=
 (EuclideanSpace.proj (𝕜:=ℝ) (ι:=CloudVertex×Bool) (i,c)).continuous.comp continuous_subtype_val
#print axioms energy_is_true_norm
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
