import SphericalDesigns.Low.Poles

/-! Bounds for the two inner integrals and the two annuli.
The latter can overlap the opposite inner region when the order exceeds 190. -/
namespace SphericalDesigns.Construction.Low
open Real Set MeasureTheory Transition
noncomputable section
set_option maxHeartbeats 1050000

variable {L n m k : ℕ} {row : Fin 26} {i : Fin 4}

def massAt (m L : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (a b : ℝ) : ℝ :=
  ∫ y in a..b, phys m L v s y

lemma reverse_integral (lp : 0 < (L:ℝ)) (m : ℕ) (v : Fin (k+1) → ℝ) (a b : ℝ) :
    massAt m L v true a b = massAt m L v false (π*L-b) (π*L-a) := by
  have e (y : ℝ) : phys m L v true y = phys m L v false (π*L-y) := by
    simp only [phys,turn,Bool.false_eq_true,if_false,if_true,PolarSampling.weight,
      show (π*L-y)/L = π-y/L by field_simp,sin_pi_sub]
  unfold massAt
  simp_rw [e]
  exact intervalIntegral.integral_comp_sub_left _ _

lemma grow (lp : 0 < (L:ℝ)) (top : m+1+k < L) (v : Fin (k+1) → ℝ)
    (s : Bool) {a b c d : ℝ} (cl : 0 ≤ c) (ca : c ≤ a) (ab : a ≤ b)
    (bd : b ≤ d) (dh : d ≤ π*L) :
    massAt m L v s a b ≤ massAt m L v s c d := by
  apply intervalIntegral.integral_mono_interval ca ab bd _ ((phys_cont top v s).intervalIntegrable ..)
  filter_upwards [ae_restrict_mem (μ:=volume) measurableSet_Ioc] with y hy
  exact phys_pos lp m v s (cl.trans hy.1.le) (hy.2.trans dh)

lemma inner_merge (lp : 0 < (L:ℝ)) (i : Fin 4) (m : ℕ) (v : Fin (k+1) → ℝ) :
    massAt m L v false 0 (polarLimit L i)+massAt m L v true 0 (polarLimit L i) =
      nearY i L (energy m L v) := by
  rw [reverse_integral lp,sub_zero]
  rfl

def edge (L : ℕ) (i : Fin 4) : ℝ :=
  if i.val < 3 then π*L-polarLimit L i else π*L

lemma edge_limit (g : Counts.Grid L n row) (big : 1000 ≤ L) (i : Fin 4) :
    β L n * (τ (g2 i):ℝ) ≤ edge L i ∧ edge L i ≤ π*L := by
  unfold edge
  split
  · next h => exact ⟨disjoint g big h,sub_le_self _ (limit0 L i)⟩
  · exact ⟨(crop g i).2.2,le_rfl⟩

lemma annulus_merge (lp : 0 < (L:ℝ)) (top : m+1+k < L)
    (i : Fin 4) (v : Fin (k+1) → ℝ) :
    let a := polarLimit L i
    let f := energy m L v
    massAt m L v false a (edge L i)+massAt m L v true a (edge L i) =
      (mult i:ℝ)*nearY i L f + 2*portion i L f := by
  intro a f
  let T : ℝ := π*L
  let W := massAt m L v false
  have w : Continuous (phys m L v false) := phys_cont top v false
  have add (x y z : ℝ) : W x y + W y z = W x z :=
    intervalIntegral.integral_add_adjacent_intervals (w.intervalIntegrable ..) (w.intervalIntegrable ..)
  rw [reverse_integral lp,edge,mult]
  change W a (if i.val < 3 then T-a else T) +
      W (T - (if i.val < 3 then T-a else T)) (T-a) =
    (((if i.val < 3 then 0 else 1):ℚ):ℝ)*(W 0 a + W (T-a) T)+2*W a (T-a)
  split
  · rw [sub_sub_cancel,Rat.cast_zero]; ring
  · rw [sub_self,Rat.cast_one]
    linarith only [add 0 a (T-a),add a (T-a) T]

lemma inner_min (g : Counts.Grid L n row) (i : Fin 4) (top : m+1+k < L)
    (v : Fin (k+1) → ℝ) (s : Bool) :
    (σ (g1 i):ℝ)*massAt m L v s 0 (polarLimit L i) ≤ arc m L n v s (τ (g1 i)) := by
  have h := (interval g top v s (g1 i) le_rfl (radius_range _).1.le).1
  have eq : arc m L n v s 0 = 0 := by simp [arc]
  rw [eq,sub_zero,mul_zero] at h
  obtain ⟨e,d,z⟩ := crop g i
  exact (mul_le_mul_of_nonneg_left (grow g.positive top v s le_rfl le_rfl (limit0 L i)
    e (d.trans z)) (sigma_pos _).le).trans h

def annulus (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (i : Fin 4) : ℝ :=
  arc m L n v s (τ (g2 i)) - arc m L n v s (τ (g1 i))

lemma annulus_max (g : Counts.Grid L n row) (big : 1000 ≤ L) (i : Fin 4)
    (top : m+1+k < L) (v : Fin (k+1) → ℝ) (s : Bool) :
    (σ (g2 i):ℝ) * annulus m L n v s i ≤
      massAt m L v s (polarLimit L i) (edge L i) := by
  have h := (interval g top v s (g2 i) (radius_range _).1.le (radii i)).2
  obtain ⟨e,d,_⟩ := crop g i
  obtain ⟨x,y⟩ := edge_limit g big i
  exact h.trans (grow g.positive top v s (limit0 L i) e d x y)

def modelTarget (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (i : Fin 4) : ℝ :=
  (poleC i:ℝ)*arc m L n v s (τ (g1 i)) - (outerV i:ℝ)*annulus m L n v s i

theorem model_sum (g : Counts.Grid L n row) (big : 1000 ≤ L) (i : Fin 4)
    (top : m+1+k < L) (v : Fin (k+1) → ℝ) :
    let f := energy m L v
    ((poleC i*σ (g1 i)-mult i*outerV i/σ (g2 i):ℚ):ℝ)*nearY i L f -
      ((2*outerV i/σ (g2 i):ℚ):ℝ)*portion i L f ≤
      modelTarget m L n v false i + modelTarget m L n v true i := by
  intro f
  have r := add_le_add (inner_min g i top v false) (inner_min g i top v true)
  rw [← mul_add,inner_merge g.positive] at r
  have s := add_le_add (annulus_max g big i top v false) (annulus_max g big i top v true)
  rw [← mul_add,annulus_merge g.positive top] at s
  have c : 0 ≤ (poleC i:ℝ) := Rat.cast_nonneg.mpr (by fin_cases i <;> decide +kernel)
  have p : 0 ≤ (outerV i:ℝ) := Rat.cast_nonneg.mpr (by fin_cases i <;> decide +kernel)
  have q := sigma_pos (g2 i)
  have bound := mul_le_mul_of_nonneg_left ((le_div_iff₀' q).mpr s) p
  unfold modelTarget
  push_cast
  simp only [div_eq_mul_inv] at bound ⊢
  linarith only [bound,mul_le_mul_of_nonneg_left r c]

end
end SphericalDesigns.Construction.Low
