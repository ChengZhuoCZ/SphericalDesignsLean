import SphericalDesigns.Projector.Action

namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536

def cross (S : State) (q : Row) (s : Bool) :=
  ∑ i ∈ range 128, (q.ext s i:ℝ) * S.x (col s) i

def inside (y : Field) (g : Goal) (s : Bool) :=
  match g with
  | .inner b p => if b=s then y s (128+p.val) else 0
  | _ => 0

def outside (S : State) (g : Goal) (s : Bool) :=
  match g with
  | .exterior b p => if b=s then S.x (col s) p.val else 0
  | _ => 0

def output (S : State) (y : Field) : Goal → ℝ
  | .inner s p => y s (128+p.val)
  | .exterior s p => S.x (col s) p.val
  | .pulse => S.h

variable {T : Bank} {S : State} {y : Field}

lemma aim_action (y : Field) (g : Goal) (s : Bool) :
    (∑ u ∈ range 128, (aim g s u:ℝ) * y s (255-u)) = 10^10*inside y g s := by
  cases g with
  | pulse | exterior _ _ => simp [aim,inside]
  | inner t p =>
    by_cases h : t=s
    · rw [sum_eq_single_of_mem (127-p.val) (mem_range.mpr (by omega))]
      · norm_num [aim,h,unit,inside,show 255-(127-p.val)=128+p.val by omega]
      · intro j _ e; simp [aim,unit,h,Ne.symm e]
    · simp [aim,h,inside]

lemma Model.hdot (a : Model T S y) (q : Row) (g : Goal) (s : Bool) :
    Projector.hdot (vec q g s) (y s) =
      10^10*inside y g s + (if s then 0 else (q.t:ℝ))*S.t + cross S q s := by
  have left (j : ℕ) (h : j ∈ range 128) :
      (vec q g s j:ℝ) * y s (255-j) =
        (aim g s j:ℝ)*y s (255-j) +
        (unit (if s then 0 else q.t) 127 j:ℝ)*y s (255-j) := by
    rw [vec,if_pos (mem_range.mp h),front,Int.cast_add,add_mul]
  rw [Projector.hdot,show 256=128+128 by rfl,sum_range_add,sum_congr rfl left,
    sum_add_distrib,aim_action, sum_eq_single_of_mem 127 (mem_range.mpr (by decide : 127 < 128))]
  · have t : ((unit (if s then 0 else q.t) 127 127:ℤ):ℝ)*y s (255-127) =
        (if s then 0 else (q.t:ℝ))*S.t := by
      cases s <;> simp [unit,a.anchor]
    rw [t]
    refine congrArg (_ + ·) (sum_congr rfl ?_)
    intro j h
    have u := mem_range.mp h
    rw [vec,if_neg (by omega),Nat.add_sub_cancel_left,a.neg s _ (by omega),
      show 127-(255-(128+j))=j by omega]
  · intro j _ hj
    simp [unit,Ne.symm hj]

lemma adjust_action (S : State) (q : Row) (g : Goal) (s : Bool) :
    (∑ j ∈ range 256, (adjust q g s j:ℝ)*S.x (col s) j) =
      10^10*outside S g s - cross S q s := by
  have a : (∑ j ∈ range 256, (zeroOrExt g s j:ℝ)*S.x (col s) j) =
      10^10*outside S g s := by
    cases g with
    | pulse | inner _ _ => simp [zeroOrExt,outside]
    | exterior t p =>
      by_cases h : t=s
      · rw [sum_eq_single_of_mem p.val (mem_range.mpr (by omega))]
        · norm_num [zeroOrExt,h,unit,outside]
        · intro j _ e; simp [zeroOrExt,h,unit,Ne.symm e]
      · simp [zeroOrExt,h,outside]
  have b : (∑ j ∈ range 256, ((if j < 128 then q.ext s j else 0:ℤ):ℝ)*S.x (col s) j) =
      cross S q s := by
    rw [show 256=128+128 by rfl,sum_range_add]
    have z (j : ℕ) : ¬128+j < 128 := by omega
    simp only [z,if_false,Int.cast_zero,zero_mul,sum_const_zero,add_zero]
    exact sum_congr rfl fun j l => by rw [if_pos (mem_range.mp l)]
  rw [←a,←b,←sum_sub_distrib]
  refine sum_congr rfl fun j _ => ?_
  unfold adjust; rw [Int.cast_sub,sub_mul];cases g <;> rfl

lemma change_action (S : State) (q : Row) (g : Goal) :
    (∑ k ∈ range 18, ∑ j ∈ range 256, (change q g k j:ℝ)*S.x k j) =
      10^10*outside S g false - cross S q false +
      (10^10*outside S g true - cross S q true) := by
  have z : (∑ k ∈ range 16, ∑ j ∈ range 256, (change q g k j:ℝ)*S.x k j) = 0 := by
    apply sum_eq_zero
    intro k u
    simp [change,not_le.mpr (mem_range.mp u)]
  rw [show 18=16+1+1 by rfl,sum_range_succ,sum_range_succ,z,zero_add,
    ←adjust_action,←adjust_action]
  rfl

end
end SphericalDesigns.Construction.Projector
