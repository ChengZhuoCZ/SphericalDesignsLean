import SphericalDesigns.Dense.Exact
import SphericalDesigns.Aliases.Pairing

/-! Drop the zero order and restrict the genuine unreserved frequencies to
the even real rows. The complex norm includes both real components. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

open Construction
open Construction.Latitude.PhysicalMass954.BoxCert (packRates sparseSource)
variable {t q L : ℕ} {a : Beam}

def insertZeros (z : OscRows t) : FullRows t :=
  WithLp.toLp 2 fun i => i.2.elim (fun _ => 0) (fun j => z ⟨i.1,j⟩)

lemma insertZeros_norm (z : OscRows t) : ‖insertZeros z‖ = ‖z‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq,Fintype.sum_sigma,Fintype.sum_sigma]
  apply sum_congr rfl
  intro i _
  rw [Fintype.sum_sum_type]
  simp [insertZeros]

def zone (q : ℕ) : ℕ := if q<110 then 0 else 10

lemma Foot.cone (h : Foot L q a) (b : L≤999) :
    Aliases.cone L (zone q) q a.angle := by
  have v := (h.proportion b).2
  unfold Aliases.cone
  rw [abs_of_pos h.sin_pos]
  by_cases l : q<110
  · simp only [Aliases.slope,Aliases.start,zone,if_pos l,if_pos (by decide : 0<6)]
    push_cast
    linarith only [v,Nat.cast_nonneg (α:=ℝ) q]
  · norm_num [Aliases.slope,Aliases.start,zone,l]
    linarith only [v]

lemma small_tail (h : Foot (t+1) q a) (b : t+1≤999) (p : 13 ≤ q) (s : ℝ) :
    ‖Aliases.residual t (zone q) q a.angle s‖ ≤ 16/10^8 := by
  apply le_of_sq_le_sq _ (by norm_num)
  apply (Aliases.bound p (h.cone b) s).trans
  by_cases l : q<110
  · simp only [Aliases.start,Aliases.rate,zone,if_pos l,if_pos (by decide : 0<6),pow_mul]
    exact (Aliases.monotone (by norm_num) (by norm_num) (le_refl 13) p).trans (by norm_num)
  · simp only [Aliases.start,Aliases.rate,zone,if_neg l,if_neg (by decide : ¬10<6),
      if_neg (by decide : ¬10<10)]
    exact (Aliases.monotone (by norm_num) (by norm_num)
      (show 13≤110 by decide) (show 110≤q by omega)).trans (by norm_num)

def tailRows (t q : ℕ) (θ s : ℝ) : Rows t :=
  cutRows t (insertZeros (Aliases.residual t (zone q) q θ s))

def offMode (q : ℕ) (θ s : ℝ) (m k : ℕ) :=
  if m = 0 then 0 else (Aliases.tail (zone q) q θ s m (m+k)).re

lemma tailRows_apply (q : ℕ) (θ s : ℝ) (i : Modes t) :
    tailRows t q θ s i = offMode q θ s i.1.val i.2.val.val := by
  have u := i.2.property.1
  simp only [tailRows,cut_apply,insertZeros,entryAt,PiLp.toLp_apply,offMode]
  split
  · rfl
  next e =>
    simp only [Sum.elim_inr,Aliases.residual,packRates,PiLp.toLp_apply,Bool.false_eq_true,
      if_false,Nat.sub_add_cancel u,Nat.sub_add_cancel (show 1 ≤ i.1.val by omega)]

theorem tail_price (h : Foot (t+1) q a) (b : t+1≤999) (p : 13 ≤ q) (s : ℝ) (y : Rows t) :
    (∑ m : Fin (t+1), ∑ k : Offset m, coefficients y m k * offMode q a.angle s m k) ≤
      16/10^8*‖y‖ := by
  rw [←inner_channels y (tailRows t q a.angle s) (fun m k => offMode q a.angle s m k)
    (tailRows_apply _ _ _),mul_comm _ ‖y‖]
  apply (real_inner_le_norm ..).trans
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  apply (cut_le _).trans
  rw [insertZeros_norm]
  exact small_tail h b p s

end
end SphericalDesigns.Dense

