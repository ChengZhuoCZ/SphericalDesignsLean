import SphericalDesigns.Dense.Difference
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.Submodule

/-! The space W(k) annihilates the first k Newton polynomials.
The shifted difference operator takes W(k) to W(k+1). -/
namespace SphericalDesigns.Dense.Difference
open Finset
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 8192

def Vanish (N k : ℕ) (x : Vec) := ∀ j < k, dot (N+1) (newton j) x = 0

abbrev Grid (N : ℕ) := EuclideanSpace ℝ (Fin (N+1))
def restrict (N : ℕ) (x : Vec) : Grid N := WithLp.toLp 2 (fun i => x i)

variable {N k m : ℕ} {x : Vec}

lemma inner_grid (N : ℕ) (x y : Vec) :
    inner ℝ (restrict N x) (restrict N y) = dot (N+1) x y := by
  rw [dot,←Fin.sum_univ_eq_sum_range,PiLp.inner_apply]
  apply sum_congr rfl;intro i _
  simp [restrict,mul_comm]

def subspace (N k : ℕ) : Submodule ℝ (Grid N) where
  carrier := { v | ∀ j < k, inner ℝ (restrict N (newton j)) v = 0 }
  zero_mem' := by intro j _;rw [inner_zero_right]
  add_mem' := by intro v w a b i h;rw [inner_add_right,a i h,b i h,add_zero]
  smul_mem' := by intro c v a i h;rw [inner_smul_right,a i h,mul_zero]

lemma in_space : restrict N x ∈ subspace N k ↔ Vanish N k x := by
  change (∀ j < k, inner ℝ (restrict N (newton j)) (restrict N x) = 0) ↔ _
  simp only [inner_grid,Vanish]

lemma project (N k : ℕ) (x : Vec) :
    ∃ y, Vanish N k y ∧ ∀ w, Vanish N k w → dot (N+1) w x = dot (N+1) w y := by
  obtain ⟨u,hu,v,hv,e⟩ := (subspace N k).exists_add_mem_mem_orthogonal (restrict N x)
  let y := fun i : ℕ => if h : i < N+1 then u ⟨i,h⟩ else 0
  have a : restrict N y = u := by
    ext i
    simp [restrict,y]
  refine ⟨y,in_space.mp (a.symm ▸ hu),?_⟩
  intro w h
  rw [←inner_grid,←inner_grid,e,a,inner_add_right,
    (Submodule.mem_orthogonal _ _).mp hv _ (in_space.mpr h),add_zero]

lemma Vanish.mono (h : Vanish N k x) (e : m ≤ k) : Vanish N m x :=
  fun j t => h j (t.trans_le e)

lemma Vanish.advance (h : Vanish N k x) : Vanish N (k+1) (shift N k x) := by
  intro j hj
  rw [shift_dot,self_adjoint,dot_comm (newton j) x]
  cases j with
  | zero =>
    rw [lap_zero]
    have a : dot (N+1) x (fun _ => 0) = 0 := by simp [dot]
    rw [a]
    by_cases e : 0 = k
    · rw [←e];simp [eig]
    · rw [dot_comm,h 0 (by omega),mul_zero,sub_zero]
  | succ j =>
    rw [triangular,dot_sub,dot_scale,dot_scale,dot_comm x (newton j),h j (by omega),
      mul_zero,sub_zero]
    by_cases e : j+1 = k
    · rw [e,sub_self]
    · rw [dot_comm x,h (j+1) (by omega),mul_zero,mul_zero,sub_zero]

lemma Vanish.all (h : Vanish N (N+1) x) : ∀ i < N+1, x i = 0 := by
  have g (k : ℕ) (hk : k ≤ N+1) : ∀ i, k ≤ i → i < N+1 → x i = 0 := by
    induction hk using Nat.decreasingInduction with
    | self => intros;omega
    | of_succ k hk ih =>
      intro i hi u
      by_cases e : k = i
      · subst i
        have z := h k hk
        rw [dot,sum_eq_single_of_mem k (mem_range.mpr hk) (by
          intro j hj hne
          rcases lt_or_gt_of_ne hne with t|t
          · rw [triangular_zero t,zero_mul]
          · rw [ih j t (mem_range.mp hj),mul_zero])] at z
        exact (mul_eq_zero.mp z).resolve_left (triangular_pos _).ne'
      · exact ih i (by omega) u
  exact fun i l => g 0 (by omega) i (by omega) l

end
end SphericalDesigns.Dense.Difference
