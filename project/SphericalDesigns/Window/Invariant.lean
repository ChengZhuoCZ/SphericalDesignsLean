import SphericalDesigns.Window.Regular
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}

open Real SphericalDesigns.Wind
open Forcing (axis)
open Arc (sourceBox)

def side (n j : ℕ) := decide (¬ 2*j<n)

lemma side_address (j : Fin n) :
    point n (side n j.val) (levelN n j.val) = (j.val:Cycle n) := by
  simp only [point,turn,side,decide_eq_true_eq,levelN]
  rw [←Int.cast_natCast (R:=Cycle n) j.val]
  congr 1; split <;> omega

lemma side_moment (g : Grid L n i) (j : Fin n) (s : Bool) :
    Forcing.initial L n s (128+levelN n j.val) =
      axis (side n j.val) s * unrounded L n s j := by
  have hp := g.large
  have lp : 0 < L := by omega
  cases s
  · simp [Forcing.initial,unrounded]
  · rw [Forcing.initial,if_pos (show true=true ∧ 128 ≤ 128+levelN n j.val by simp)]
    simp only [
      Nat.add_sub_cancel_left,unrounded,if_true,side,axis,Bool.and_true,
      decide_eq_true_eq,levelN,center_angle lp]
    by_cases h : 2*j.val < n
    · rw [if_neg (not_not.mpr h),min_eq_left (by omega),one_mul]
    rw [if_pos h,min_eq_right (by omega),Nat.cast_sub (by omega),Nat.cast_sub
      (show 1 ≤ n by omega),Nat.cast_one]
    have e : (4*((n:ℝ)-1-j.val)+3)*step n = π - (4*(j.val:ℝ)+3)*step n := by
      linarith only [step_identity n]
    rw [e,cos_pi_sub];ring

lemma physical_read (g : Grid L n i) (v : Field n) (w : Motion.space L n i) (z : Aux n)
    (j : Fin n) (s : Bool) :
    localOutput L (field v w 1 z) 1 (side n j.val) s (128+levelN n j.val) =
      axis (side n j.val) s * output L (rhs v w) z s j := by
  rw [localOutput,side_moment g,unit_field,show ((128+levelN n j.val:ℕ):ℤ)-128=levelN n j.val
    by omega,side_address]
  ring

lemma x_axis (n j : ℕ) (x : ℝ) : axis (side n j) true*x = orientedX n j x := by
  simp only [axis,side,Bool.and_true,decide_eq_true_eq,orientedX]
  split_ifs <;> first | contradiction | ring

lemma first_y : ∀ i : Fin 26, i.val < 25 →
    (sourceBox i 0).yl = 0 ∧ (sourceBox i 0).yu = 0 := by decide +kernel

lemma Context.polar_site (a : Context L n i T W p) (u : Trial v w) (q : Linked v w 1 z)
    (j : Fin n) (hj : levelN n j.val < 128) :
    (sourceBox i (levelN n j.val)).represented
      (orientedX n j (output L (rhs v w) z true j))
      (if levelN n j.val=0 then 0 else output L (rhs v w) z false j) := by
  have row (s : Bool) :=
    (a.result u (show |(1:ℝ)| ≤ 1 by norm_num) (a.unit u q) q (side n j.val)
      (.inner s ⟨_,hj⟩)).unit
  have t := row true
  have f := row false
  simp only [Projector.output,Projector.endpoints,if_true,Bool.false_eq_true,if_false,
    physical_read a.grid,x_axis] at t f
  simp only [axis,Bool.and_false,Bool.false_eq_true,if_false,one_mul] at f
  push_cast at t
  refine ⟨by linarith only [t.1],by linarith only [t.2],?_⟩
  by_cases e : levelN n j.val=0
  · rw [e,if_pos rfl,(first_y i a.cell).1,(first_y i a.cell).2];norm_num
  · rw [if_neg e] at f ⊢
    dsimp only at f; push_cast at f
    constructor <;> linarith only [f.1,f.2]

lemma Context.central_site (a : Context L n i T W p) (u : Trial v w) (q : Linked v w 1 z)
    (j : Fin n) (hj : 128 ≤ levelN n j.val) :
    (sourceBox i (levelN n j.val)).represented
      (orientedX n j (output L (rhs v w) z true j))
      (if levelN n j.val=0 then 0 else output L (rhs v w) z false j) := by
  have x := a.middle_output u q true j hj
  have y := a.middle_output u q false j hj
  rw [if_pos rfl,abs_le] at x
  rw [if_neg (by decide : ¬false=true),abs_le] at y
  obtain ⟨l,t,r,b,_⟩ := a.physical.2
  have h₁ : ((sourceBox i 128).xl:ℝ) ≤ -7610000 := by exact_mod_cast l
  have h₂ : 7610000 ≤ ((sourceBox i 128).xu:ℝ) := by exact_mod_cast t
  have h₃ : ((sourceBox i 128).yl:ℝ) ≤ -18100000 := by exact_mod_cast r
  have h₄ : 18100000 ≤ ((sourceBox i 128).yu:ℝ) := by exact_mod_cast b
  rw [show sourceBox i (levelN n j.val) = sourceBox i 128 by rw [sourceBox,sourceBox,min_eq_left hj,min_self],
    if_neg (by omega),orientedX]
  split <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith only [x.1,x.2,y.1,y.2,h₁,h₂,h₃,h₄]

theorem Context.invariant (a : Context L n i T W p) : Invariant L n i := by
  intro v w b h z q
  have u : Trial v w := ⟨b,h⟩
  have e : Linked v w 1 z := by simpa only [Linked,one_smul] using q
  refine (box_iff _).mpr (fun j => ?_)
  rcases lt_or_ge (levelN n j.val) 128 with t|t
  · exact a.polar_site u e j t
  · exact a.central_site u e j t

theorem Context.design (a : Context L n i T W p) (m : Arc.Matrices) (s : Dual.Six) :
    HasSquareDesign (L-1) :=
  Bridge.design m s a.grid a.cell a.big a.regular a.invariant

end
end SphericalDesigns.Construction.Window
