import SphericalDesigns.Arc.Forms

/-! A purely real implication for finite Cholesky witnesses. The exact
target and the witness are compared in absolute row norm, with no use
of a numerical factorization algorithm. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel Transition
noncomputable section
set_option maxHeartbeats 1200000

variable {S T : Finset ℕ} {M : Bessel.Matrix} {E : ℝ}

def gram (s : Finset ℕ) (K : ℕ → ℕ → ℝ) (i j : ℕ) :=
  ∑ k ∈ s, K i k * K j k

def solutions (S s : Finset ℕ) (K : ℕ → ℕ → ℝ) (a : ℕ → ℝ) :=
  ∑ k ∈ s, dot S a (fun i => K i k) ^ 2

lemma gram_eq (S s : Finset ℕ) (K : ℕ → ℕ → ℝ) (a : ℕ → ℝ) :
    form S a (gram s K) = solutions S s K a := by
  simpa only [one_mul,outer,gram,solutions] using gram_sum S a s (fun _ => 1) (fun k i => K i k)

lemma solution_pos (S s : Finset ℕ) (K : ℕ → ℕ → ℝ) (a : ℕ → ℝ) :
    0 ≤ solutions S s K a := sum_nonneg fun _ _ => sq_nonneg _

def Sym (S : Finset ℕ) (M : Bessel.Matrix) := ∀ i ∈ S, ∀ j ∈ S, M i j = M j i
def Rows (S : Finset ℕ) (M : Bessel.Matrix) (E : ℝ) :=
  ∀ i ∈ S, ∑ j ∈ S, |M i j| ≤ E

lemma Rows.mono (h : Rows T M E) (s : S ⊆ T) : Rows S M E :=
  fun i hi => (sum_le_sum_of_subset_of_nonneg s (fun _ _ _ => abs_nonneg _)).trans (h i (s hi))

lemma row_lower (a : ℕ → ℝ) (hs : Sym S M) (hr : Rows S M E) :
    -(E * ∑ i ∈ S,a i ^ 2) ≤ form S a M := by
  have one (i j : ℕ) : -(|M i j| *a i^2 + |M i j| *a j^2) ≤ 2*(a i*a j*M i j) := by
    rcases le_total 0 (M i j) with u|u
    · rw [abs_of_nonneg u]
      linarith only [mul_nonneg u (sq_nonneg (a i+a j))]
    · rw [abs_of_nonpos u]
      linarith only [mul_nonpos_of_nonpos_of_nonneg u (sq_nonneg (a i-a j))]
  have q := sum_le_sum (s:=S) (fun i _ => sum_le_sum (s:=S) (fun j _ => one i j))
  have l : (∑ i ∈ S, ∑ j ∈ S, |M i j| *a i^2) ≤ E * ∑ i ∈ S,a i^2 := by
    rw [mul_sum]
    exact sum_le_sum fun i h => by rw [←sum_mul]; exact mul_le_mul_of_nonneg_right (hr i h) (sq_nonneg _)
  have e : (∑ i ∈ S, ∑ j ∈ S, |M i j| *a j^2) = ∑ i ∈ S, ∑ j ∈ S, |M i j| *a i^2 := by
    rw [sum_comm]
    exact sum_congr rfl fun i hi => sum_congr rfl fun j hj => by rw [hs i hi j hj]
  simp only [sum_neg_distrib,sum_add_distrib,←mul_sum] at q
  rw [e] at q
  unfold form
  linarith only [q,l]

def difference (M : Bessel.Matrix) (s : Finset ℕ) (K : ℕ → ℕ → ℝ) (δ : ℝ)
    (i j : ℕ) := M i j + diag δ i j - gram s K i j

structure Check (S : Finset ℕ) (M : Bessel.Matrix) (s : Finset ℕ)
    (K : ℕ → ℕ → ℝ) (δ E : ℝ) : Prop where
  sym : Sym S M
  bound : Rows S (difference M s K δ) E

variable {s : Finset ℕ} {K : ℕ → ℕ → ℝ} {δ : ℝ}

lemma Check.sym_difference (h : Check T M s K δ E) (sub : S ⊆ T) :
    Sym S (difference M s K δ) := by
  intro i hi j hj
  have g : gram s K i j = gram s K j i := sum_congr rfl fun _ _ => mul_comm ..
  have d : diag δ i j = diag δ j i := if_congr eq_comm rfl rfl
  rw [difference,difference,h.sym i (sub hi) j (sub hj),g,d]

theorem Check.lower (h : Check T M s K δ E) (sub : S ⊆ T) (a : ℕ → ℝ) :
    solutions S s K a ≤ form S a M + (δ+E)*(∑ i ∈ S, a i^2) := by
  have t := row_lower a (h.sym_difference sub) (h.bound.mono sub)
  unfold difference at t
  rw [diff,plus,diag_eq,gram_eq] at t
  linarith only [t]

def Adequate (S : Finset ℕ) (r : Fin 4) (M : Bessel.Matrix) (R : (ℕ → ℝ) → ℝ) :=
  ∀ a, R a ≤ form S a M + (coeffErr r:ℝ)*(∑ i ∈ S,a i^2)

def reserve (S s : Finset ℕ) (K : ℕ → ℕ → ℝ) (a : ℕ → ℝ) :=
  solutions S s K a + 1/10^7*(∑ i ∈ S,a i^2)

lemma reserve_pos (S s : Finset ℕ) (K : ℕ → ℕ → ℝ) (a : ℕ → ℝ) : 0 ≤ reserve S s K a :=
  add_nonneg (solution_pos ..) (mul_nonneg (by norm_num) (sum_nonneg fun _ _ => sq_nonneg _))

theorem Check.reserve_bound (h : Check T M s K δ E) (sub : S ⊆ T) {r : Fin 4}
    (allowance : δ+E+1/10^7 ≤ (coeffErr r:ℝ)) :
    Adequate S r M (reserve S s K) := by
  intro a
  have e := mul_le_mul_of_nonneg_right allowance (sum_nonneg (s:=S) fun i _ => sq_nonneg (a i))
  unfold reserve
  linarith only [h.lower sub a,e]

theorem Check.adequate (h : Check T M s K δ E) (sub : S ⊆ T) {r : Fin 4}
    (allowance : δ+E ≤ (coeffErr r:ℝ)) : Adequate S r M (fun _ => 0) := by
  intro a
  exact (solution_pos S s K a).trans ((h.lower sub a).trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_right allowance (sum_nonneg fun _ _ => sq_nonneg _))))

end
end SphericalDesigns.Construction.Arc
