import SphericalDesigns.Arc.Factors

/-! Bounds on the population times the common multiplier squared.
The stronger correlated enclosure can be intersected with the
independent enclosure at every equal split beyond level forty-four. -/
namespace SphericalDesigns.Construction.Arc
open Real Low Staggered
set_option maxHeartbeats 1400000
set_option maxRecDepth 8192

def minCount (d : ℕ) (e : Bool) : ℚ :=
  let l := (quantity d (qLo d):ℚ)
  if 45 ≤ d ∧ e then max l (lowerC d) else l

def roof (d : ℕ) : ℚ := (quantity d (qHi d):ℚ)/sQ d^2

def maxCount (d : ℕ) (e : Bool) : ℚ :=
  if e then (if 45 ≤ d then min (roof d) (upperC d) else roof d)
  else (quantity d (qHi d):ℚ)

def sizeBound (d : ℕ) : ℚ := (boundPrice d:ℚ)*roof d

set_option maxHeartbeats 0 in
theorem sizes : ∀ d : Fin 304, ∀ e : Bool, 0 ≤ minCount d.val e ∧
    minCount d.val e ≤ roof d.val ∧ 0 ≤ maxCount d.val e ∧ maxCount d.val e ≤ roof d.val := by
  decide +kernel

noncomputable section
variable {L n d q : ℕ} {i : Fin 26} {e south : Bool}

lemma quantity_mono (d : ℕ) : Monotone (quantity d) := by
  intro x y h
  unfold quantity
  split <;> omega

def CountRange (L n d q : ℕ) (e : Bool) : Prop :=
  (minCount d e:ℝ) ≤ quantity d q * common L n d e ^ 2 ∧
    quantity d q * common L n d e ^ 2 ≤ (maxCount d e:ℝ)

lemma weight_pair (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (hd : d < 304) (l : qLo d ≤ q) (u : q ≤ qHi d)
    (eq : 45 ≤ d → q = Counts.q L n i (site n south d)) (e : Bool) :
    CountRange L n d q e := by
  obtain ⟨a,b⟩ := common_bounds g big hd e
  have h1 : (quantity d (qLo d):ℝ) ≤ quantity d q := by exact_mod_cast quantity_mono d l
  have h2 : (quantity d q:ℝ) ≤ quantity d (qHi d) := by exact_mod_cast quantity_mono d u
  have t := h1.trans (le_mul_of_one_le_right (Nat.cast_nonneg _) a)
  have w : (quantity d q:ℝ)*common L n d e^2 ≤ (roof d:ℝ) := by
    unfold roof; push_cast
    simpa only [←mul_div_assoc,mul_one] using mul_le_mul h2 b (sq_nonneg _) (Nat.cast_nonneg _)
  cases e
  · simp only [CountRange,minCount,maxCount,Bool.false_eq_true,and_false,if_false,
      Rat.cast_natCast]
    exact ⟨t,by simpa [common] using h2⟩
  by_cases h : 45 ≤ d
  · have z := correlated g hi big hd h south
    have y : (quantity d q:ℝ) = 4*(Counts.q L n i (site n south d):ℝ) := by
      rw [eq h,quantity,if_neg (by omega)];push_cast;rfl
    dsimp only at z
    rw [←y] at z
    simp only [CountRange,minCount,maxCount,h,if_true,and_self,Rat.cast_max,Rat.cast_min,
      Rat.cast_natCast]
    exact ⟨max_le t z.1,le_min w z.2⟩
  · simpa [CountRange,minCount,maxCount,h] using And.intro t w

lemma Fits.bounds {x y : ℝ} {b : Box} (f : Fits b x y) (i : Bool) :
    0 ≤ scale b.l i ∧ scale b.l i ≤ scale (spacing x y) i ∧
      scale (spacing x y) i ≤ scale b.u i := by
  obtain ⟨δ,s,v,h⟩ := f
  have a : spacing x y = s := by
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact spacing_eq _ _ _ v
    · rw [spacing_swap]; exact spacing_eq _ _ _ v
  rw [a]
  cases i
  · simp [scale]
  · exact ⟨v.nonneg,v.low,v.high⟩

end
end SphericalDesigns.Construction.Arc

