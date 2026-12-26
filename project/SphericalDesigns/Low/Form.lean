import SphericalDesigns.Low.Allocation

/-! Separation of the central samples from the signed real form.
All polar terms, including the negative squares, remain in the two charges. -/
namespace SphericalDesigns.Construction.Low
open Real Finset Transition Staggered SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1150000

variable {L n j m k : ℕ} {i : Fin 4} {row : Fin 26} {a b : ℕ → ℝ}

def realRow (L n : ℕ) (row : Fin 26) (a b : ℕ → ℝ) (m : ℕ) (v : Fin (k+1) → ℝ)
    (j : ℕ) : ℝ :=
  signedRow (levelN n j) (Counts.q L n row j) (Counts.p L n row j) (m+1)
    (comp m L v false (a j)) (comp m L v true (a j))
    (comp m L v false (b j)) (comp m L v true (b j))

def plain (L n : ℕ) (row : Fin 26) (a b : ℕ → ℝ) (m : ℕ) (v : Fin (k+1) → ℝ)
    (j : ℕ) : ℝ :=
  2*Counts.q L n row j*(energy m L v (a j) + energy m L v (b j))

def polar (L n : ℕ) (row : Fin 26) (a b : ℕ → ℝ) (m : ℕ) (v : Fin (k+1) → ℝ)
    (south : Bool) : ℝ :=
  charged (index (m+1)) n (realRow L n row a b m v) (plain L n row a b m v) south

def score (L n : ℕ) (row : Fin 26) (a b : ℕ → ℝ) (m : ℕ) (v : Fin (k+1) → ℝ) : ℝ :=
  ∑ j ∈ range n, realRow L n row a b m v j

theorem allocate (g : Counts.Grid L n row) (large : 1000 ≤ L) (low : m+1 < 310)
    (a b : ℕ → ℝ) (v : Fin (k+1) → ℝ) :
    polar L n row a b m v false + polar L n row a b m v true +
      (omegaV (index (m+1)):ℝ)*outer (index (m+1)) n (Counts.q L n row) a b (energy m L v) ≤
      score L n row a b m v := by
  apply divide (size_n g large) (index (m+1)) (realRow L n row a b m v) (plain L n row a b m v)
  · intro j
    exact mul_nonneg (by positivity) (add_nonneg (energy_pos ..) (energy_pos ..))
  · intro j k0
    have pr := price k0 low large g.spacing.1 g.spacing.2 g.counts
    have lev := (start_min (index (m+1))).trans k0.2
    rw [realRow,flat_row lev (by omega) pr]
    simp only [siteNorm,Complex.norm_real,Real.norm_eq_abs,sq_abs,plain,energy]

theorem assigned (g : Counts.Grid L n row) (large : 1000 ≤ L) (low : m+1 < 310)
    (close : Close (index (m+1)) L n a b) (top : m+1+k < L) (v : Fin (k+1) → ℝ) :
    let i := index (m+1)
    let f := energy m L v
    polar L n row a b m v false + polar L n row a b m v true +
      106/1000*(98/100)^2*(omegaV i:ℝ)*portion i L f -
      4*(omegaV i:ℝ)*(loss i:ℝ)*allY L f ≤ score L n row a b m v := by
  intro i f
  have a1 := allocate g large low a b v
  have b1 := energy_samples g large close top v
  have op : 0 ≤ (omegaV i:ℝ) := by unfold omegaV; split <;> norm_num
  unfold WindowBound at b1
  linarith only [a1,mul_le_mul_of_nonneg_left b1 op]

lemma limit0 (L : ℕ) (i : Fin 4) : 0 ≤ polarLimit L i := by
  refine le_min (by positivity) ?_
  have d : 0 < (inflation:ℝ) := by norm_num [inflation]
  apply div_nonneg _ d.le
  have u : 0 < τ (g1 i) := by fin_cases i <;> decide +kernel
  exact Rat.cast_nonneg.mpr u.le

lemma integral_pos {V : ℝ → ℝ} (pos : ∀ y, 0 ≤ V y) (lp : 0 < L)
    {c d : ℝ} (lo : 0 ≤ c) (mid : c ≤ d) (hi : d ≤ π*L) :
    0 ≤ ∫ y in c..d, PolarSampling.weight L y * V y := by
  have h : 0 < (L:ℝ) := by exact_mod_cast lp
  apply intervalIntegral.integral_nonneg mid
  intro y hy
  exact mul_nonneg (mul_nonneg h.le (sin_nonneg_of_nonneg_of_le_pi
    (div_nonneg (lo.trans hy.1) h.le) ((div_le_iff₀ h).mpr (hy.2.trans hi)))) (pos y)

lemma splitY {V : ℝ → ℝ} (pos : ∀ y, 0 ≤ V y) (C : Continuous V) (lp : 0 < L) (i : Fin 4) :
    0 ≤ nearY i L V ∧ 0 ≤ portion i L V ∧
      nearY i L V + portion i L V = fullY L V := by
  let a := polarLimit L i
  let T := π*L
  let W := fun y => PolarSampling.weight L y * V y
  have p : 0 ≤ a := limit0 L i
  have u : a ≤ T/2 := min_le_left ..
  have w : Continuous W := (weight_cont L).mul C
  refine ⟨add_nonneg (integral_pos pos lp le_rfl p (by linarith only [u,p]))
      (integral_pos pos lp (by linarith only [u,p]) (by linarith only [p]) le_rfl),
    integral_pos pos lp p (by linarith only [u]) (by linarith only [p]),?_⟩
  change ((∫ y in (0:ℝ)..a,W y)+(∫ y in T-a..T,W y))+(∫ y in a..T-a,W y)=∫ y in (0:ℝ)..T,W y
  rw [add_right_comm,intervalIntegral.integral_add_adjacent_intervals
    (w.intervalIntegrable ..) (w.intervalIntegrable ..),
    intervalIntegral.integral_add_adjacent_intervals (w.intervalIntegrable ..) (w.intervalIntegrable ..)]

end
end SphericalDesigns.Construction.Low
