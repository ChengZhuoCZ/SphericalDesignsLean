import SphericalDesigns.Triangle.Real

/-! Fill in the lower half by symmetry. The largest possible number
of entries in a row is at most 2161, which suffices for the row norm. -/
namespace SphericalDesigns.Construction.Triangle
open Finset Moments Gram Bessel Arc Low MeridianFourier Transition
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 24576

variable {i j k s u v m l n : ℕ} {r : Fin 4}
  {A : Sheet} {T : Family} {L : Columns} {S : Spec} {V : Bank} {F : Data} {W : Weights}

lemma parity (m : ℕ) : sineParity m = (m%2 == 1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [sineParity,ih,Bool.eq_iff_iff]
    simp
    omega

lemma inside : i ∈ active s n ↔ i ≤ n ∧ i%2 = s%2 ∧ s ≤ i := by
  rw [mem_active,parity,parity,Bool.eq_iff_iff]
  simp only [beq_iff_eq]
  omega

lemma active_sub (h : s ≤ m) (p : m%2 = s%2) : active m n ⊆ active s n := by
  intro i hi
  rw [inside] at hi ⊢
  exact ⟨hi.1,hi.2.1.trans p,h.trans hi.2.2⟩

lemma upper {i k s N : ℕ} (a : i ∈ active s N) (b : k ∈ active s N) (l : i ≤ k) :
    ∃ u j, i = col s u ∧ k = col (col s u) j := by
  rw [inside] at a b
  exact ⟨(i-s)/2,(k-i)/2,by unfold col;omega,by unfold col;omega⟩

lemma card_bound (r : Fin 4) (s : ℕ) : (active s (degree r)).card ≤ 2161 := by
  have sub : active s (degree r) ⊆ range 2161 := by
    intro i hi
    exact mem_range.mpr (Nat.lt_succ_of_le ((inside.mp hi).1.trans (degree_bound r)))
  exact (card_le_card sub).trans (by simp)

def Verified (S : Spec) (L : Columns) (s m : ℕ) :=
  Check (active s (degree S.r)) (S.form m) (range L.length) (K L s) (allowance S.r) (1/10^9)

theorem validate (u0 : Exact V (truncated (endAt S.r) W) A) (v0 : Checked V F)
    (w : WeightsFit W S) (t : ∀ r, Pieces r (T r)) (f : Valid F)
    (b : L.length ≤ 1200) (hm : m < 309)
    (ok : Run A T S.r L m s 0 (span S.r s)) : Verified S L s m := by
  have bound (i k : ℕ) (a : i ∈ active s (degree S.r)) (c : k ∈ active s (degree S.r))
      (ik : i ≤ k) : |err S L s m i k| ≤ 3/10^13 := by
    obtain ⟨u,j,rfl,rfl⟩ := upper a c ik
    have x := inside.mp a
    have h := ok ⟨u,(col_le (x.2.2.trans x.1)).mpr x.1⟩
    rw [zero_add] at h
    exact entry_bound u0 v0 w t f b hm (inside.mp c).1 h
  refine ⟨fun i _ k _ => form_symm ..,?_⟩
  intro i hi
  refine (sum_le_sum (g:=fun _ => (3:ℝ)/10^13) ?_).trans ?_
  · intro k hk
    change |err S L s m i k| ≤ _
    rcases le_total i k with h|h
    · exact bound i k hi hk h
    · rw [err_symm]
      exact bound k i hk hi h
  · rw [sum_const,nsmul_eq_mul]
    have d : ((active s (degree S.r)).card : ℝ) ≤ 2161 := by exact_mod_cast card_bound S.r s
    linarith only [d]

lemma amount (r : Fin 4) : allowance r + 1/10^9 ≤ (coeffErr r:ℝ) := by
  fin_cases r <;> norm_num [allowance,coeffErr,Matrix.cons_val]

lemma extra : allowance 1 + 1/10^9 + 1/10^7 ≤ (coeffErr 1:ℝ) := by
  norm_num [allowance,coeffErr,Matrix.cons_val]

theorem Verified.adequate (h : Verified S L s l) (le : s ≤ m) (p : m%2 = s%2) :
    Adequate (active m (degree S.r)) S.r (S.form l) (fun _ => 0) :=
  Check.adequate h (active_sub le p) (amount _)

theorem Verified.reserve_bound (h : Verified S L s l) (q : S.r = 1) :
    Adequate (active s (degree S.r)) S.r (S.form l)
      (reserve (active s (degree S.r)) (range L.length) (K L s)) :=
  Check.reserve_bound h (Finset.Subset.refl _) (by rw [q];exact extra)

end
end SphericalDesigns.Construction.Triangle
