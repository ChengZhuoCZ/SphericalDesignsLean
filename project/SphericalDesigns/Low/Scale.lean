import SphericalDesigns.Low.Form

/-! The variable x in the Bessel comparison satisfies y = β x.
Retaining the exact ratio in place of the decimal mesh endpoints matters
at the 0.001 tolerance. -/
namespace SphericalDesigns.Construction.Low
open Real Transition SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 800000

def β (L n : ℕ) : ℝ := mesh L (2*n+1)/(5935/1000)

lemma inf_pos : 0 < (inflation:ℝ) := by norm_num [inflation]
lemma inf_one : 1 ≤ (inflation:ℝ) := by norm_num [inflation]
lemma sigma_pos (i : Fin 4) : 0 < (σ i:ℝ) :=
  Rat.cast_pos.mpr (by fin_cases i <;> decide +kernel)

lemma radius_range (i : Fin 4) : 0 < (τ i:ℝ) ∧ (τ i:ℝ) ≤ 1830 := by
  have v : 0 < τ i ∧ τ i ≤ 1830 := by fin_cases i <;> decide +kernel
  exact ⟨Rat.cast_pos.mpr v.1,by exact_mod_cast v.2⟩

lemma radii (i : Fin 4) : (τ (g1 i):ℝ) ≤ (τ (g2 i):ℝ) :=
  Rat.cast_le.mpr (by fin_cases i <;> decide +kernel)

lemma sigma_bound (i : Fin 4) : (σ i:ℝ) * (inflation:ℝ)^2 ≤ 1 := by
  have u : σ i * inflation^2 ≤ 1 := by fin_cases i <;> decide +kernel
  exact_mod_cast u

variable {L n : ℕ} {row : Fin 26}

lemma beta (g : Counts.Grid L n row) :
    0 < β L n ∧ β L n ≤ (inflation:ℝ) ∧ 1 ≤ (inflation:ℝ)*β L n := by
  obtain ⟨p,lo,hi⟩ := g.mesh_product
  obtain ⟨a,_,_,d⟩ := g.enclose
  unfold β
  norm_num [inflation]
  refine ⟨by positivity,?_,?_⟩ <;> linarith only
    [lo,hi,mul_le_mul_of_nonneg_left d p.le,mul_le_mul_of_nonneg_left a p.le]

lemma crop (g : Counts.Grid L n row) (i : Fin 4) :
    polarLimit L i ≤ β L n * (τ (g1 i):ℝ) ∧
    β L n * (τ (g1 i):ℝ) ≤ β L n * (τ (g2 i):ℝ) ∧
    β L n * (τ (g2 i):ℝ) ≤ π*L := by
  obtain ⟨bp,bl,bh⟩ := beta g
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  refine ⟨(min_le_right ..).trans ?_,mul_le_mul_of_nonneg_left (radii i) bp.le,?_⟩
  · apply (div_le_iff₀ inf_pos).mpr
    linarith only [mul_le_mul_of_nonneg_right bh (radius_range (g1 i)).1.le]
  · have z := mul_le_mul bl (radius_range (g2 i)).2 (radius_range (g2 i)).1.le inf_pos.le
    norm_num [inflation] at z
    linarith only [z,l,mul_le_mul_of_nonneg_right pi_gt_three.le g.positive.le]

lemma disjoint (g : Counts.Grid L n row) (big : 1000 ≤ L)
    {i : Fin 4} (small : i.val < 3) :
    β L n * (τ (g2 i):ℝ) ≤ π*L-polarLimit L i := by
  have h : τ (g2 i) = 1560 := by rw [g2,if_pos small]; rfl
  have l : 1000 ≤ (L:ℝ) := by exact_mod_cast big
  have a := (beta g).2.1
  have b : polarLimit L i ≤ π*L/2 := min_le_left ..
  norm_num [inflation] at a
  rw [h]
  push_cast
  linarith only [l,a,b,mul_le_mul_of_nonneg_right pi_gt_d6.le g.positive.le]

lemma sinc_bound (g : Counts.Grid L n row) (i : Fin 4)
    {x : ℝ} (xp : 0 ≤ x) (xh : x ≤ (τ i:ℝ)) :
    (σ i:ℝ)*(inflation:ℝ)^2 ≤ sinc (β L n*x/L) := by
  obtain ⟨p,u,_⟩ := beta g
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  have lp := g.positive
  rcases eq_or_lt_of_le xp with e|e
  · rw [←e,mul_zero,zero_div,sinc_zero]
    exact sigma_bound i
  have a := (lt_div_iff₀ (sq_pos_of_pos inf_pos)).mp (true_sinc_factors i l)
  have le : β L n*x/L ≤ (inflation:ℝ)*(τ i:ℝ)/L :=
    div_le_div_of_nonneg_right (mul_le_mul u xh xp inf_pos.le) lp.le
  have large : (inflation:ℝ)*(τ i:ℝ)/L ≤ 97/50 := by
    rw [div_le_iff₀ lp]
    have w := mul_le_mul_of_nonneg_left (radius_range i).2 inf_pos.le
    norm_num [inflation] at w ⊢
    linarith only [l,w]
  have pos : 0 < β L n*x/L := by positivity
  exact a.le.trans (decreasing_sinc ⟨pos,le.trans large⟩ ⟨pos.trans_le le,large⟩ le)

lemma factors (g : Counts.Grid L n row) (i : Fin 4)
    {x : ℝ} (xp : 0 ≤ x) (xh : x ≤ (τ i:ℝ)) :
    let s := sinc (β L n*x/L)
    0 ≤ s ∧ (σ i:ℝ) ≤ (β L n)^2*s ∧ (σ i:ℝ)*(β L n)^2 ≤ s := by
  intro s
  obtain ⟨p,u,v⟩ := beta g
  have a : (σ i:ℝ)*(inflation:ℝ)^2 ≤ s := sinc_bound g i xp xh
  have b : 0 < (σ i:ℝ) := sigma_pos i
  refine ⟨(mul_nonneg b.le (sq_nonneg _)).trans a,?_,
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ p.le u 2) b.le).trans a⟩
  have d := pow_le_pow_left₀ zero_le_one v 2
  rw [one_pow,mul_pow] at d
  linarith only [mul_le_mul_of_nonneg_left d b.le,mul_le_mul_of_nonneg_left a (sq_nonneg (β L n))]

end
end SphericalDesigns.Construction.Low
