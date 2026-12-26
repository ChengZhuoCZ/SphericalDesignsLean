import SphericalDesigns.Motion.Space
import SphericalDesigns.Box954.DirectionalRead

/-! All motions in the common Hilbert ball give an injective, labelled
cloud on the unit sphere. The meridian coordinate increases colatitude. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (south east tangent_orth)
open Latitude.PhysicalMass954 (latitudeAfter)
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 1200000
variable {L n : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

def angle (X Y : ℕ → ℝ) (a : Vertex L n i) : ℝ :=
  ordinate L n i X Y (first a.2) a.1.val / L

def velocity (X Y : ℕ → ℝ) (a : Vertex L n i) : space L n i →ₗ[ℝ] Ambient where
  toFun w := (w.val (a,true)/L) • south (angle X Y a) (az a.2) +
    (w.val (a,false)/L) • east (az a.2)
  map_add' u v := by
    simp only [Submodule.coe_add,PiLp.add_apply,add_div,add_smul]
    abel
  map_smul' c u := by
    simp only [Submodule.coe_smul,PiLp.smul_apply,smul_eq_mul,mul_div_assoc,
      RingHom.id_apply,smul_add,smul_smul]

lemma orth (X Y : ℕ → ℝ) (a : Vertex L n i) (w : space L n i) :
    ⟪(seed L n i X Y a).val,velocity X Y a w⟫ = 0 := by
  have h := tangent_orth (angle X Y a) (az a.2)
  change ⟪(latlon (angle X Y a) (az a.2)).val,_⟫ = _
  simp only [velocity,LinearMap.coe_mk,AddHom.coe_mk,inner_add_right,real_inner_smul_right,
    h.1,h.2.1,mul_zero,add_zero]

lemma length_sq (lp : 0 < (L:ℝ)) (X Y : ℕ → ℝ) (a : Vertex L n i) (w : space L n i) :
    (L*‖velocity X Y a w‖)^2 = power w a := by
  obtain ⟨_,_,se,ss,ee⟩ := tangent_orth (angle X Y a) (az a.2)
  have es : ⟪east (az a.2),south (angle X Y a) (az a.2)⟫ = 0 := (real_inner_comm ..).trans se
  rw [mul_pow,←real_inner_self_eq_norm_sq]
  simp only [velocity,LinearMap.coe_mk,AddHom.coe_mk,inner_add_left,inner_add_right,
    real_inner_smul_left,real_inner_smul_right,ss,se,es,ee,mul_zero,zero_add,add_zero,mul_one,power]
  field_simp

lemma length_eq (lp : 0 < (L:ℝ)) (X Y : ℕ → ℝ) (a : Vertex L n i) (w : space L n i) :
    ‖velocity X Y a w‖ = √(power w a)/L := by
  rw [←length_sq lp X Y a w,sqrt_sq (mul_nonneg lp.le (norm_nonneg _)),mul_div_cancel_left₀ _ lp.ne']

def moved (X Y : ℕ → ℝ) (w : space L n i) (a : Vertex L n i) : Sphere2 :=
  exponential (seed L n i X Y a) (velocity X Y a w) (orth X Y a w)

theorem latitude (lp : 0 < (L:ℝ)) (X Y : ℕ → ℝ) (w : space L n i) (a : Vertex L n i) :
    Real.arccos ((moved X Y w a).val 2) =
      latitudeAfter L (angle X Y a) (w.val (a,true)) (w.val (a,false)) := by
  have z : (velocity X Y a w) 2 = -(w.val (a,true)/L)*sin (angle X Y a) := by
    change (w.val (a,true)/L)*(-sin (angle X Y a))+(w.val (a,false)/L)*0 = _
    ring
  change Real.arccos (cos ‖velocity X Y a w‖*cos (angle X Y a) +
     Real.sinc ‖velocity X Y a w‖*(velocity X Y a w) 2) = _
  rw [z,length_eq lp]
  unfold latitudeAfter power
  congr 1
  ring

theorem injective (g : Grid L n i) (B : InCells i n X Y)
    {w : space L n i} (hw : ‖w‖ ≤ 85/1000) : Function.Injective (moved X Y w) := by
  apply g.exponential_injective B (fun a => velocity X Y a w) (fun a => orth X Y a w)
  intro a
  rw [length_eq g.positive]
  exact div_le_div_of_nonneg_right ((Real.sqrt_le_sqrt (one_le w a)).trans (by
    rw [Real.sqrt_sq (norm_nonneg _)];exact hw)) g.positive.le

end
end SphericalDesigns.Construction.Motion

