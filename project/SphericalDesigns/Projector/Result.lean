import SphericalDesigns.Projector.Identity

namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot Arc
noncomputable section
set_option maxHeartbeats 2500000
set_option maxRecDepth 65536

variable {i : Fin 26} {T : Bank} {W : Limits} {S : State} {g : Goal} {q : Row}
  {y : Field} {l r : ℝ}

theorem Model.predict (a : Model T S y) (h : Safe q) (g : Goal) :
    prediction T g q S = 10^21*output S y g := by
  have t := a.action h g true
  have f := a.action h g false
  rw [a.hdot,if_pos rfl,zero_mul] at t
  rw [a.hdot,if_neg (by decide : ¬false=true)] at f
  rw [prediction,total_eq,change_action]
  cases g with
  | inner b p | exterior b p =>
    cases b <;> simp only [pulseTerm,Int.cast_add,Int.cast_zero,inside,outside,output,
      if_true,Bool.false_eq_true,Bool.true_eq_false,if_false] at t f ⊢ <;> linear_combination -t - f
  | pulse =>
    simp only [pulseTerm,Int.cast_add,Int.cast_pow,Int.cast_ofNat,inside,outside,output] at t f ⊢
    linear_combination -t - f

def Result (l r : ℝ) (i : Fin 26) (g : Goal) (x : ℝ) :=
  ∃ c d : ℝ, (endpoints i g).1/10^9 < c-d ∧ c+d < (endpoints i g).2/10^9 ∧
      |x-l*c| ≤ r*d

theorem conclusion (p : Placed i T W) (a : Model T S y) (v : Valid l r W S) (g : Goal) :
    Result l r i g (output S y g) := by
  obtain ⟨q,h⟩ := p g
  obtain ⟨s,h₁,h₂⟩ := h
  let c := (cost T W g q).1
  let d := (cost T W g q).2
  have z : |10^9*prediction T g q S - l*c| ≤ r*d := pricing v s
  rw [a.predict s] at z
  have m : ((endpoints i g).1:ℝ)*10^21 < (c:ℝ)-d := by exact_mod_cast h₁
  have u : (c:ℝ)+d < ((endpoints i g).2:ℝ)*10^21 := by exact_mod_cast h₂
  refine ⟨(c:ℝ)/10^30,(d:ℝ)/10^30,by linarith only [m],by linarith only [u],?_⟩
  rw [abs_le] at z ⊢
  constructor <;> linarith only [z.1,z.2]

theorem Result.strict {x : ℝ} (p : Result l r i g x) (w : |l| ≤ r) (rpos : 0 < r)
    (h : endpoints i g = (-g.bound,g.bound)) :
    |x| < r*(g.bound/10^9) := by
  obtain ⟨c,d,L,U,V⟩ := p
  rw [h] at L U
  dsimp only at L U
  rw [Int.cast_neg] at L
  have b : |c|+d < g.bound/10^9 := by
    rw [←lt_sub_iff_add_lt,abs_lt]
    constructor <;> linarith
  have z := abs_add_le (x-l*c) (l*c)
  rw [sub_add_cancel,abs_mul] at z
  refine (z.trans (add_le_add V (mul_le_mul_of_nonneg_right w (abs_nonneg _)))).trans_lt ?_
  rw [←mul_add,add_comm]
  exact mul_lt_mul_of_pos_left b rpos

theorem Result.unit {x : ℝ} (p : Result 1 1 i g x) :
    (endpoints i g).1/10^9 < x ∧ x < (endpoints i g).2/10^9 := by
  obtain ⟨c,d,L,U,V⟩ := p
  rw [abs_le] at V
  constructor <;> linarith

end
end SphericalDesigns.Construction.Projector
