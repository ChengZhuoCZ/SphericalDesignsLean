import SphericalDesigns.Orbits.Taylor
import SphericalDesigns.FixedPoint

/-! A direct application of Brouwer with a rectangular approximate
right inverse. The correction coefficients can be rounded arbitrarily
provided the three explicit inequalities on each row hold. -/
namespace SphericalDesigns.Orbits
open Finset Set
noncomputable section
set_option maxHeartbeats 850000

variable {n d t b : ℕ} {sym : Bool} {K : Fin n → Kind}
  {x : Fin n → Position} {ε T : ℝ}

def cube (d : ℕ) : Set (Fin d → ℝ) := Icc (fun _ => -1) (fun _ => 1)

lemma cube_abs {y : Fin d → ℝ} (h : y ∈ cube d) (j : Fin d) : |y j| ≤ 1 :=
  abs_le.mpr ⟨h.1 j,h.2 j⟩

def lin (u y : Fin d → ℝ) := ∑ j, u j * y j

lemma lin_bound {u y : Fin d → ℝ} (h : y ∈ cube d) (r : 0 ≤ ε)
    (f : ∀ j, |u j| * d ≤ ε) : |lin u y| ≤ ε := by
  cases d with
  | zero => simpa [lin] using r
  | succ d =>
    have dp : (0:ℝ) < ↑(d+1:ℕ) := by positivity
    refine le_trans (abs_sum_le_sum_abs ..) ?_
    calc
      _ ≤ ∑ _ : Fin (d+1), ε/↑(d+1:ℕ) := by
        apply sum_le_sum
        intro j _
        rw [abs_mul]
        exact (mul_le_of_le_one_right (abs_nonneg _) (cube_abs h j)).trans
          ((le_div_iff₀ dp).mpr (f j))
      _ = ε := by rw [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,mul_div_cancel₀ _ dp.ne']

def idEntry (i j : Fin d) : ℝ := if i=j then 1 else 0

lemma cube_zero (T : ℝ) (pos : 0 < T) (F : Fin d → (Fin d → ℝ) → ℝ)
    (cont : ∀ i, Continuous (F i))
    (self : ∀ y ∈ cube d, ∀ i, |y i - T * F i y| ≤ 1) :
    ∃ y ∈ cube d, ∀ i, F i y = 0 := by
  let B := cube d
  let G : C(B,B) :=
    ⟨fun y => ⟨fun i => y.val i - T * F i y.val, by
      have e := fun i => abs_le.mp (self y.val y.property i)
      exact ⟨fun i => (e i).1,fun i => (e i).2⟩⟩,by
      apply Continuous.subtype_mk
      apply continuous_pi
      intro i
      exact ((continuous_apply i).comp continuous_subtype_val).sub
        (continuous_const.mul ((cont i).comp continuous_subtype_val))⟩
  have zero : (0 : Fin d → ℝ) ∈ B := ⟨fun _ => by simp,fun _ => by simp⟩
  obtain ⟨y,eq⟩ := brouwer_fixed_point B (convex_Icc ..) isCompact_Icc ⟨_,zero⟩ G
  refine ⟨y.val,y.property,fun i => ?_⟩
  have e := congrArg (fun u : B => u.val i) eq
  change y.val i - T*F i y.val = y.val i at e
  exact (mul_eq_zero.mp (sub_eq_self.mp e)).resolve_left pos.ne'

theorem approximate_zero (pos : 0 < T) (F : Fin d → (Fin d → ℝ) → ℝ)
    (c : Fin d → ℝ) (A : Fin d → Fin d → ℝ) (cont : ∀ i, Continuous (F i))
    (base : ∀ i, |T*c i| ≤ 1/4)
    (linear : ∀ i j, |idEntry i j - T*A i j| * d ≤ 1/4)
    (error : ∀ y ∈ cube d, ∀ i, T * |F i y - c i - lin (A i) y| ≤ 1/4) :
    ∃ y ∈ cube d, ∀ i, F i y = 0 := by
  apply cube_zero T pos F cont
  intro y hy i
  have l := lin_bound hy (by norm_num : (0:ℝ) ≤ 1/4) (linear i)
  have e : lin (fun j => idEntry i j - T*A i j) y = y i - T * lin (A i) y := by
    simp only [lin,sub_mul,sum_sub_distrib,mul_assoc,← mul_sum,idEntry,ite_mul,one_mul,
      zero_mul,sum_ite_eq,Finset.mem_univ,if_true]
  rw [e] at l
  have z := error y hy i
  rw [← abs_of_pos pos,← abs_mul] at z
  have x := abs_le.mp (base i)
  have b := abs_le.mp l
  have r := abs_le.mp z
  exact abs_le.mpr ⟨by linarith only [x.1,x.2,b.1,b.2,r.1,r.2],
    by linarith only [x.1,x.2,b.1,b.2,r.1,r.2]⟩

def move (x : Fin n → Position) (Z V : Fin n → Fin d → ℝ) (y : Fin d → ℝ)
    (a : Fin n) : Position := shift (x a) (lin (Z a) y) (lin (V a) y)

lemma cheb_cont (r : ℕ) : Continuous (fun v => cheb v r) := by
  induction r using Nat.twoStepInduction with
  | zero => simp [cheb,continuous_const]
  | one => simp only [cheb]; exact continuous_id
  | more r h0 h1 =>
    simp only [cheb]
    exact ((continuous_const.mul continuous_id).mul h1).sub h0

lemma equation_cont (t b : ℕ) (sym : Bool) (K : Fin n → Kind) (x : Fin n → Position)
    (Z V : Fin n → Fin d → ℝ) (r k : ℕ) :
    Continuous (fun y => equation t b sym K (move x Z V y) r k) := by
  have L (f : Fin d → ℝ) : Continuous (lin f) := by unfold lin; fun_prop
  have A (i : Fin n) : Continuous (fun y => term b r k (move x Z V y i)) := by
    have vz := continuous_const (y:=(x i).z) |>.add (L (Z i))
    have vv := continuous_const (y:=(x i).v) |>.add (L (V i))
    exact ((vz.pow _) |>.mul ((continuous_const.sub (vz.pow 2)).pow _)).mul
      ((cheb_cont r).comp vv)
  unfold equation
  exact (continuous_const.mul ((continuous_finset_sum _ (fun i _ => continuous_const.mul (A i))).add
    continuous_const)).sub continuous_const

end
end SphericalDesigns.Orbits
