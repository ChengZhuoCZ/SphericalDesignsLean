import SphericalDesigns.Bessel.Expansion
import SphericalDesigns.Low.Frame

/-! The coefficient and norm charges in (7). The actual dual norm can
be used throughout the comparison. It bounds all the needed test
functionals and the two independent copies have the correct total cost. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier Transition Low
noncomputable section
set_option maxHeartbeats 1050000

def degree (i : Fin 4) : ℕ := if i.val < 3 then 1870 else 2160

lemma degree_eq (i : Fin 4) : (degree i:ℝ) = (cutoff i:ℝ) := by
  unfold degree cutoff
  split <;> norm_num

lemma coeffErr_pos (i : Fin 4) : 0 < (coeffErr i:ℝ) :=
  Rat.cast_pos.mpr (by fin_cases i <;> decide +kernel)

variable {m k L n t : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool}
    {A : ℕ → ℝ} {a b : ℕ → ℝ}

def cost (i : Fin 4) (L n m : ℕ) (A : ℕ → ℝ) :=
  (coeffErr i:ℝ) * (∑ j ∈ active m (degree i), coefficient (gap L n) L A j ^ 2)
    + 1/10^7 * size L n A

lemma cost_le (g : Counts.Grid L n row) (i : Fin 4) (m : ℕ) (A : ℕ → ℝ) :
    cost i L n m A ≤ (modelError i:ℝ) * size L n A := by
  have b := square_bound g m (degree i) A
  have pi0 : (piLo:ℝ) ≤ π := by norm_num [piLo];linarith [pi_gt_d6]
  have p : 0 < (piLo:ℝ) := by norm_num [piLo]
  have c := div_le_div_of_nonneg_left (mul_nonneg (dim_pos (degree i)).le B_pos.le) p pi0
  have e := mul_le_mul_of_nonneg_left (b.trans (mul_le_mul_of_nonneg_right c (size_pos g A)))
    (coeffErr_pos i).le
  refine (add_le_add_right e _).trans_eq ?_
  simp only [dim,degree_eq,B,modelError]
  push_cast
  ring

def Comparison (L n : ℕ) (row : Fin 26) (a b : ℕ → ℝ) (m : ℕ) (v : Fin (k+1) → ℝ)
    (s : Bool) (A : ℕ → ℝ) (R : ℝ) : Prop :=
  let i := index (m+1)
  modelTarget m L n v s i + R - cost i L n m A ≤ polar L n row a b m v s

theorem to_arc (g : Counts.Grid L n row) (top : m+1+k < L)
    (v : Fin (k+1) → ℝ) (R : Bool → ℝ)
    (h : ∀ s A, Spectrum m L n v s A → Comparison L n row a b m v s A (R s)) :
    ∃ N, ArcTest L n row a b m v R N := by
  choose A sp using exists_spectrum g top v
  refine ⟨fun s => size L n (A s),?_,?_⟩
  · intro s
    exact (sub_le_sub_left (cost_le g _ _ _) _).trans (h s _ (sp s))
  · dsimp only
    linarith only [(sp false).size_bound g top,(sp true).size_bound g top]

theorem to_tests (g : Counts.Grid L n row) (lt : t < L)
    (h : ∀ j : Fin t, Staggered.order j < 310 → ∀ v : Fin (Orders.width j+1) → ℝ,
      ∀ s A, Spectrum j.val L n v s A → Comparison L n row a b j.val v s A 0) :
    PolarTests L n row a b t := by
  intro j low v
  have top : j.val+1+Orders.width j < L := by unfold Orders.width; omega
  obtain ⟨N,u⟩ := to_arc g top v (fun _ => 0) (h j low v)
  exact ⟨_,N,fun _ => le_rfl,u⟩

end
end SphericalDesigns.Construction.Bessel
