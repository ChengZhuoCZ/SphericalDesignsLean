import SphericalDesigns.Counts.Rounding
import SphericalDesigns.WindTail.AllSigned

/-! From integer increments to an actual family of polygon sizes. -/
namespace SphericalDesigns.Construction.Counts
open Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind Staggered
noncomputable section
set_option maxHeartbeats 700000

def mass (L n : ℕ) (i : Fin 26) (j : ℕ) : ℕ := (delta L n i j).toNat

def q (L n : ℕ) (i : Fin 26) (j : ℕ) : ℕ :=
  if levelN n j = 0 then mass L n i j else (mass L n i j + 1)/2

def p (L n : ℕ) (i : Fin 26) (j : ℕ) : ℕ := mass L n i j - q L n i j

def phaseA (n j : ℕ) : ℝ := if 2*j < n then 0 else 1/4
def phaseB (n j : ℕ) : ℝ := phaseA n j + 1/2

variable {L n j : ℕ} {i : Fin 26}

theorem Grid.delta_info (g : Grid L n i) (jn : j < n) :
    (levelN n j = 0 → delta L n i j = 13) ∧
    (levelN n j ≠ 0 → 26 ≤ delta L n i j) ∧
    (levelN n j ≠ 0 → j ≠ 40 → 2 ∣ delta L n i j) := by
  by_cases cap : levelN n j < 21
  · rw [g.fixed_delta jn cap]
    by_cases endp : levelN n j = 0
    · simp [endp,(rows_checked i).2.1]
    obtain ⟨l,_,even⟩ := (rows_checked i).2.2.2.1 ⟨levelN n j,cap⟩ (Nat.pos_of_ne_zero endp)
    exact ⟨fun h => (endp h).elim,fun _ => by exact_mod_cast l,fun _ _ => by exact_mod_cast even⟩
  have int := le_of_not_gt cap
  have lo := g.away_mass jn int
  have e := (abs_le.mp (g.delta_error int)).1
  refine ⟨by omega,fun _ => ?_,fun _ h => ?_⟩
  · exact_mod_cast (show (26:ℝ) ≤ (delta L n i j:ℝ) by linarith only [e,lo])
  · rw [Int.dvd_iff_emod_eq_zero,g.delta_parity int,if_neg h]

lemma Grid.mass_cast (g : Grid L n i) (jn : j < n) :
    (mass L n i j:ℤ) = delta L n i j := by
  obtain ⟨a,b,_⟩ := g.delta_info jn
  exact Int.toNat_of_nonneg (by omega)

lemma Grid.mass_real (g : Grid L n i) (jn : j < n) :
    (mass L n i j:ℝ) = (delta L n i j:ℝ) := by exact_mod_cast g.mass_cast jn

lemma Grid.mass_fixed (g : Grid L n i) (jn : j < n) (cap : levelN n j < 21) :
    mass L n i j = fixed i (levelN n j) := by
  exact_mod_cast (g.mass_cast jn).trans (g.fixed_delta jn cap)

lemma Grid.actual_prefix (g : Grid L n i) (hj : j ≤ n) :
    ((∑ k ∈ range j, mass L n i k : ℕ):ℤ) = count L n i j := by
  induction j with
  | zero => simp [count_zero]
  | succ j ih =>
    rw [sum_range_succ,Nat.cast_add,ih (by omega),g.mass_cast (by omega),delta]
    ring

theorem Grid.total (g : Grid L n i) : ∑ k ∈ range n, mass L n i k = L^2 := by
  exact_mod_cast (g.actual_prefix le_rfl).trans g.count_end

lemma split_sum (L n : ℕ) (i : Fin 26) (j : ℕ) : q L n i j + p L n i j = mass L n i j := by
  unfold q p
  unfold q
  split <;> omega

theorem Grid.polygon_count (g : Grid L n i) :
    (∑ j ∈ range n, (q L n i j + p L n i j)) = L^2 := by
  simp only [split_sum,g.total]

theorem Grid.sizes (g : Grid L n i) (jn : j < n) :
    (levelN n j = 0 → q L n i j = 13 ∧ p L n i j = 0) ∧
    (levelN n j ≠ 0 → 13 ≤ p L n i j ∧ p L n i j ≤ q L n i j ∧
      q L n i j ≤ p L n i j + 1 ∧ (j ≠ 40 → p L n i j = q L n i j)) := by
  obtain ⟨a,b,c⟩ := g.delta_info jn
  have e := g.mass_cast jn
  unfold p q
  constructor
  · intro h
    simp only [if_pos h]
    have := a h
    omega
  · intro h
    simp only [if_neg h]
    have := b h
    refine ⟨by omega,by omega,by omega,fun j40 => ?_⟩
    have dv := c h j40
    omega

lemma Grid.odd_group (g : Grid L n i) :
    q L n i 40 = p L n i 40 + (L^2 % 2) := by
  have long := g.length
  have jn : 40 < n := by omega
  have lv : levelN n 40 = 40 := by unfold levelN; omega
  have parity := g.delta_parity (by omega : 21 ≤ levelN n 40)
  rw [if_pos rfl,← g.mass_cast jn] at parity
  have e : mass L n i 40 % 2 = L^2 % 2 := by exact_mod_cast parity
  unfold p q
  rw [if_neg (by omega)]
  omega

theorem Grid.counts (g : Grid L n i) : RingCounts L n (q L n i) (p L n i) := by
  constructor
  · intro j jn
    obtain ⟨a,b⟩ := g.sizes jn
    by_cases h : levelN n j = 0
    · exact (a h).1.ge
    · exact (b h).1.trans (b h).2.1
  · intro j jn
    obtain ⟨a,b⟩ := g.sizes jn
    exact if h : levelN n j = 0 then .inl (a h).2 else .inr (b h).1
  · intro j jn h h40
    have long := g.length
    apply (g.sizes jn).2 h |>.2.2.2
    unfold levelN at h40
    omega
  · intro j jn
    rw [split_sum]
    by_cases cap : levelN n j < 21
    · left
      rw [g.mass_fixed jn cap]
      by_cases e : levelN n j = 0
      · rw [e,(rows_checked i).2.1]
        norm_num
      · exact ((rows_checked i).2.2.2.1 ⟨_,cap⟩ (Nat.pos_of_ne_zero e)).2.1
    · right
      rw [g.mass_real jn]
      linarith only [(abs_le.mp (g.delta_error (le_of_not_gt cap))).2]
  · intro j jn h
    rw [split_sum,g.mass_real jn]
    exact inner_error h

theorem Grid.phases (g : Grid L n i) (jn : j < n) :
    admissible (levelN n j) (q L n i j) (p L n i j) (phaseA n j) (phaseB n j) := by
  constructor
  · intro h
    obtain ⟨a,b⟩ := (g.sizes jn).1 h
    rw [a]
    exact ⟨⟨6,rfl⟩,b⟩
  · exact fun u v => ⟨g.counts.paired j jn u v,rfl⟩

/-- This version only requires matching the actual sampling window.
There is no hypothesis on sums of signed terms, counts or grid ratios. -/
theorem Grid.signed_bound (g : Grid L n i) {a b : ℕ → ℝ} (D : SiteBounds L n a b)
    {r k : ℕ} (top : r+2+k < L) (high : 310 ≤ r+2) (w : Fin (k+1) → ℂ) :
    191/10^5*nativeEnergy (r+1) k w ≤
      ∑ j ∈ range n, nativeRow r L n (q L n i) (p L n i) a b w j :=
  all_signed_lower g.counts D g.large top high g.ratios.1 g.ratios.2.1 g.ratios.2.2 g.spacing.1 w

end
end SphericalDesigns.Construction.Counts
