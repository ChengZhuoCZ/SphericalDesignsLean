import SphericalDesigns.Motion.Exponential
import SphericalDesigns.Box954.FourierPairing
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-! The derivative and its quadratic error on the entire Hilbert ball. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (south east oscDrop observeRows oscContract)
open scoped RealInnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 1600000
variable {L n : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

def value (X Y : ℕ → ℝ) (w : space L n i) : OscRows (L-1) :=
  observeRows (L-1) (fun a => scaledRows (L-1) (moved X Y w a))

def node (X Y : ℕ → ℝ) (a : Vertex L n i) : space L n i →ₗ[ℝ] FullRows (L-1) :=
  (trueLinear (L-1) (seed L n i X Y a)).toLinearMap.comp (velocity X Y a)

def J (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) : space L n i →L[ℝ] OscRows (L-1) :=
  ((oscDrop (L-1)).comp (∑ a : Vertex L n i, node X Y a)).toContinuousLinearMap

lemma apply_J (X Y : ℕ → ℝ) (w : space L n i) :
    J L n i X Y w = oscDrop (L-1) (∑ a : Vertex L n i, node X Y a w) := by
  simp only [J,LinearMap.coe_toContinuousLinearMap',LinearMap.comp_apply,LinearMap.sum_apply]

theorem taylor (lp : 0 < (L:ℝ)) (X Y : ℕ → ℝ) (w : space L n i) :
    ‖value X Y w - Aliases.initial L n i X Y - J L n i X Y w‖ ≤ √3/8*‖w‖^2 := by
  have h : (((L-1:ℕ):ℝ)+1) = L := by
    have p : 1 ≤ L := Nat.one_le_iff_ne_zero.mpr (by exact_mod_cast lp.ne')
    rw [Nat.cast_sub p,Nat.cast_one,sub_add_cancel]
  unfold value Aliases.initial observeRows
  rw [apply_J,←map_sub,←map_sub,←sum_sub_distrib,←sum_sub_distrib,←energy,mul_sum]
  apply (oscContract ..).trans
  apply (norm_sum_le ..).trans
  apply sum_le_sum
  intro a _
  rw [←length_sq lp X Y a w,←h]
  exact linear_taylor (L-1) (seed L n i X Y a) (velocity X Y a w) (orth X Y a w)

def direction (θ φ scale : ℝ) (c : Bool) : Ambient :=
  (1/scale) • (if c then south θ φ else east φ)

lemma decompose (X Y : ℕ → ℝ) (a : Vertex L n i) (w : space L n i) :
    velocity X Y a w =
      w.val (a,true) • direction (angle X Y a) (az a.2) L true +
      w.val (a,false) • direction (angle X Y a) (az a.2) L false := by
  simp only [velocity,LinearMap.coe_mk,AddHom.coe_mk,direction,if_true,Bool.false_eq_true,
    if_false,smul_smul,←mul_div_assoc,mul_one]

def read {t : ℕ} (L : ℕ) (y : OscRows t) (θ φ : ℝ) (b : Bool) : ℝ :=
  ⟪y,oscDrop t (trueLinear t (latlon θ φ) (direction θ φ L b))⟫

def probe (X Y : ℕ → ℝ) (y : OscRows (L-1)) : Field L n i :=
  fun z => read L y (angle X Y z.1) (az z.1.2) z.2

theorem adjoint (X Y : ℕ → ℝ) (y : OscRows (L-1)) :
    ((J L n i X Y)†) y = center (probe X Y y) := by
  apply ext_inner_right ℝ
  intro w
  rw [ContinuousLinearMap.adjoint_inner_left,apply_J,map_sum,inner_sum,center_pair]
  apply sum_congr rfl
  intro a _
  simp only [node,LinearMap.comp_apply,ContinuousLinearMap.coe_coe,decompose,map_add,
    map_smul,inner_add_right,real_inner_smul_right,probe,read]
  rfl

end
end SphericalDesigns.Construction.Motion

