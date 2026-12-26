import SphericalDesigns.Arc.TaylorRow

/-! Signed comparison at one channel of an uncertain pair. The penalty
and the scalar error are always subtracted, also for W<0. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel
noncomputable section
set_option maxHeartbeats 1100000

structure Row where
  box : Box
  east : Bool
  diff : Bool
  η : ℝ
  W : ℝ
  ρ : ℝ

namespace Row

def weight (R : Row) := R.W - R.ρ*|R.W|
def penalty (R : Row) := |R.W|/R.ρ - R.W
def width (R : Row) := ∑ k ∈ count, R.box.h R.diff R.η k
def nominal (R : Row) (D : ℕ → ℝ) := combination (R.box.g R.diff) D
def debit (R : Row) (m : ℕ) := R.penalty * ((R.box.tail R.diff R.η m R.east)^2 / 0.001)
def price (R : Row) (k : ℕ) := R.penalty * (R.width / 0.999) * R.box.h R.diff R.η k
def lower (R : Row) (D : ℕ → ℝ) := R.weight * R.nominal D ^ 2 - ∑ k ∈ count,R.price k * (D k)^2
def value (R : Row) (m N : ℕ) (a : ℕ → ℝ) := R.lower (data m N a R.east R.box.t)

def Rules (R : Row) (r : Fin 4) :=
  0 < scale R.box.l R.diff ∧ 0 < R.ρ ∧ R.ρ ≤ 1 ∧
    R.box.z + R.box.u ≤ 1 ∧ 0 ≤ R.box.t ∧ R.box.t ≤ (Transition.τ (Transition.g2 r):ℝ)

variable {R : Row} {r : Fin 4} {δ s a c : ℝ}

lemma Rules.penalty_pos (u : R.Rules r) : 0 ≤ R.penalty := by
  obtain ⟨_,p,v,_⟩ := u
  apply sub_nonneg.mpr
  exact (le_abs_self _).trans (le_div_iff₀ p |>.mpr
    (mul_le_of_le_one_right (abs_nonneg _) v))

lemma Rules.debit_pos (u : R.Rules r) (m : ℕ) : 0 ≤ R.debit m :=
  mul_nonneg u.penalty_pos (by positivity)

theorem compare (u : R.Rules r) (h : Inside R.box δ s)
    (ha : |a-1| ≤ R.η) {D : ℕ → ℝ} {Z M : ℝ} {m : ℕ} (mp : 0 ≤ M)
    (e : |Z-R.nominal D| ≤ (∑ k ∈ count, R.box.h R.diff R.η k * |D k|) +
      R.box.tail R.diff R.η m R.east * √M) :
    R.lower D - R.debit m * M ≤ R.W * Z^2 := by
  obtain ⟨p,u,v,_⟩ := u
  have nn (k : ℕ) (_ : k ∈ count) : 0 ≤ R.box.h R.diff R.η k :=
    mul_nonneg (b_pos _).le (h.spread_pos p _ ((abs_nonneg _).trans ha))
  have q := signed_taylor_sample_lower count (R.box.h R.diff R.η) D
    (R.nominal D) (Z-R.nominal D) _ (√M) R.W R.ρ u v nn
    (by rw [Real.norm_eq_abs];exact e)
  rw [add_sub_cancel,Real.norm_eq_abs,Real.norm_eq_abs,sq_abs,sq_abs,sq_sqrt mp] at q
  refine le_trans (le_of_eq ?_) q
  simp only [lower,debit,price,width,weight,penalty,mul_assoc,←mul_sum]
  ring

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {south : Bool} {A : ℕ → ℝ}

theorem signed (u : R.Rules r) (h : Inside R.box δ s)
    (ha : |a-1| ≤ R.η) (hc : |c-1| ≤ R.η)
    (sp : Spectrum m L n v south A) (g : Counts.Grid L n row) :
    R.value m (degree r) (vector L n A) - R.debit m * size L n A ≤
      R.W * sample (field L n m A R.east) R.box.t δ s a c R.diff ^ 2 :=
  compare u h ha (size_pos g A) (h.approx u.1 ha hc u.2.2.2.1 sp g r _ u.2.2.2.2.1 u.2.2.2.2.2)

theorem weighted (u : R.Rules r) (h : Inside R.box δ s)
    (ha : |a-1| ≤ R.η) (hc : |c-1| ≤ R.η)
    (sp : Spectrum m L n v south A) (g : Counts.Grid L n row)
    {W : ℝ} (w : R.W ≤ W * scale s R.diff ^ 2) :
    let F := field L n m A R.east 0
    R.value m (degree r) (vector L n A) - R.debit m * size L n A ≤
      W * pm R.diff (a*F (R.box.t+(δ+s))) (c*F (R.box.t+(δ-s))) ^ 2 := by
  intro F
  refine (signed u h ha hc sp g).trans
    ((mul_le_mul_of_nonneg_right w (sq_nonneg _)).trans_eq ?_)
  have t := u.1.trans_le (h.scale_le _)
  rw [sample,divided,mul_assoc,←mul_pow,mul_div_cancel₀ _ t.ne']

end Row
end
end SphericalDesigns.Construction.Arc
