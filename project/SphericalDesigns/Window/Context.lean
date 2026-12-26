import SphericalDesigns.Window.Inputs
import SphericalDesigns.Projector.Result

/-! Inputs for one cell. The floating point search does not enter
these hypotheses. The tables are entirely integral. -/
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}

structure Tables (i : Fin 26) (T : Bank) (W : Projector.Limits) (p : ℕ) : Prop where
  profiles : Forcing.Profile i W
  mass : Forcing.Stored i p W
  physical : Forcing.Physical i W p
  middle : Forcing.Middle T
  flip : Forcing.Reflected T
  body : Forcing.Covered T W p
  placed : Projector.Placed i T W

structure Context (L n : ℕ) (i : Fin 26) (T : Bank) (W : Projector.Limits) (p : ℕ)
    : Prop extends Tables i T W p where
  grid : Grid L n i
  big : 1000 ≤ L
  cell : i.val < 25
  accuracy : Accuracy L n T

lemma Context.length (c : Context L n i T W p) : 528 ≤ n := Low.size_n c.grid c.big

structure Trial (v : Field n) (w : Motion.space L n i) : Prop where
  mem : v ∈ box n i
  cap : ‖w‖ ≤ 85/1000

lemma Trial.cells (u : Trial v w) : Arc.UniformCells i n (X v) (Y v) := extract_box u.mem

theorem Context.estimate (a : Context L n i T W p) (u : Trial v w)
    (hl : |l| ≤ r) (z : Aux n) :
    Estimate L (inputs v w l z) (field v w l z) l r z.2 := by
  have e : field v w l z - tips L n l z.2 - signal L (inputs v w l z) =
      l • (nonlinear (X v) (Y v) w - ∑ k ∈ range 15, Bridge.piece (X v) (Y v) w k) := by
    rw [field,rhs,tips,split_sum a.grid,smul_sub,smul_add,smul_add]
    change _ + (nulls _ _ _ + Bridge.transfer _ _ _) - _ - _ = _
    abel
  have t := truncate a.grid (u.cells.inCells a.cell) u.cap
  intro s b
  change |(field v w l z - tips L n l z.2 - signal L (inputs v w l z)) s b| ≤ _
  rw [e,Pi.smul_apply,Pi.smul_apply,smul_eq_mul,abs_mul,←Real.norm_eq_abs]
  rw [Real.norm_eq_abs,← Real.norm_eq_abs ((nonlinear _ _ _ - _) s b)]
  exact mul_le_mul hl ((norm_le_pi_norm _ b).trans ((norm_le_pi_norm _ s).trans (t.le.trans_eq (by norm_num))))
    (norm_nonneg _) ((abs_nonneg _).trans hl)

def Linked (v : Field n) (w : Motion.space L n i) (l : ℝ) (z : Aux n) :=
  Balanced L n (l • rhs v w) (l • targets L n i v) z

lemma Linked.ext (a : Linked v w l z) (s : Bool) (d : Fin (n+1)) :
    field v w l z s (neg d) = z.1 s d :=
  congrFun (congrFun a.1 s) d

lemma Linked.endpt (a : Linked v w l z) (hn : 0 < n) (u : Bool) :
    field v w l z false (point n u 0) =
      l*actualY L n i (X v) (Y v) (Arc.site n u 0) := by
  have q := congrFun a.2 u
  rw [ends_eq _ _ hn,Pi.smul_apply,targets,ends_eq _ _ hn,smul_eq_mul] at q
  have e : point n u 0 = ((if u then n-1 else 0 : ℕ):Cycle n) := by
    cases u
    · simp [point,turn]
    · simp [point,turn,Nat.cast_sub hn]
  rw [e]
  simpa only [inside,LinearMap.coe_mk,AddHom.coe_mk,field,Arc.site,Nat.sub_zero,trial,
    Bool.false_eq_true,if_false] using q

end
end SphericalDesigns.Construction.Window
