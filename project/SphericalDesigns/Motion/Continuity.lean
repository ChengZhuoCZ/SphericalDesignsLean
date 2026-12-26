import SphericalDesigns.Motion.Adjoint
import SphericalDesigns.Box954.CanonicalRing
import SphericalDesigns.Box954.CanonicalRight

/-! Joint continuity, including the zero tangent and the empty polygons. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (south east oscDrop observeRows continuous_axes3)
noncomputable section
set_option maxHeartbeats 1800000
variable {L n : ℕ} {i : Fin 26} {T : Type*} [TopologicalSpace T]
    {X Y : T → ℕ → ℝ} {w : T → space L n i}

def Coordinates (n : ℕ) (X : T → ℕ → ℝ) :=
  ∀ j : Fin n, Continuous fun x => X x j.val

lemma angle_cont (hx : Coordinates n X) (hy : Coordinates n Y) (a : Vertex L n i) :
    Continuous fun x => angle (X x) (Y x) a := by
  have x := hx a.1
  have y := hy a.1
  unfold angle ordinate
  split_ifs <;> simp only [plusOffset,minusOffset,halfSpace,varianceInput,Counts.z] <;>
    split_ifs <;> fun_prop

lemma seed_cont (hx : Coordinates n X) (hy : Coordinates n Y) (a : Vertex L n i) :
    Continuous fun x => (seed L n i (X x) (Y x) a).val := by
  have c := angle_cont hx hy a
  exact continuous_axes3 ((Real.continuous_sin.comp c).mul continuous_const)
    ((Real.continuous_sin.comp c).mul continuous_const) (Real.continuous_cos.comp c)

lemma velocity_cont (hx : Coordinates n X) (hy : Coordinates n Y)
    (hw : Continuous w) (a : Vertex L n i) :
    Continuous fun x => velocity (X x) (Y x) a (w x) := by
  have c := angle_cont hx hy a
  have south_cont : Continuous fun x => south (angle (X x) (Y x) a) (az a.2) :=
    continuous_axes3 ((Real.continuous_cos.comp c).mul continuous_const)
      ((Real.continuous_cos.comp c).mul continuous_const) (Real.continuous_sin.comp c).neg
  exact ((((coord_cont a true).comp hw).div_const (L:ℝ)).smul south_cont).add
    ((((coord_cont a false).comp hw).div_const (L:ℝ)).smul continuous_const)

theorem J_cont (L : ℕ) (i : Fin 26) (hx : Coordinates n X) (hy : Coordinates n Y) :
    Continuous fun x => J L n i (X x) (Y x) := by
  apply continuous_clm_apply.mpr
  intro v
  simp_rw [apply_J]
  have c (a : Vertex L n i) : Continuous fun x => node (X x) (Y x) a v := by
    have d : Continuous fun x => trueLinear (L-1) (seed L n i (X x) (Y x) a) :=
      ((smooth_rows (L-1)).continuous_fderiv (by norm_num)).comp (seed_cont hx hy a)
    exact d.clm_apply (velocity_cont hx hy continuous_const a)
  exact (oscDrop (L-1)).toContinuousLinearMap.continuous.comp
    (continuous_finset_sum (univ : Finset (Vertex L n i)) (fun a _ => c a))

theorem moved_cont (hx : Coordinates n X) (hy : Coordinates n Y) (hw : Continuous w)
    (a : Vertex L n i) : Continuous fun x => moved (X x) (Y x) (w x) a := by
  have v := velocity_cont hx hy hw a
  exact (((Real.continuous_cos.comp v.norm).smul (seed_cont hx hy a)).add
    ((Real.continuous_sinc.comp v.norm).smul v)).subtype_mk _

theorem value_cont (hx : Coordinates n X) (hy : Coordinates n Y) (hw : Continuous w) :
    Continuous fun x => value (X x) (Y x) (w x) := by
  exact (oscDrop (L-1)).toContinuousLinearMap.continuous.comp
    (continuous_finset_sum (univ : Finset (Vertex L n i)) (fun a _ =>
      (continuous_scaledRows (L-1)).comp (moved_cont hx hy hw a)))

end
end SphericalDesigns.Construction.Motion

