import SphericalDesigns.Counts.Caps

/-! Prefix counts are first chosen in ℤ. Positivity of the increments
is established before converting to ℕ or using their parity. -/
namespace SphericalDesigns.Construction.Counts
open Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 1100000

def initialSum (i : Fin 26) : ℕ → ℕ
  | 0 => 0
  | j+1 => initialSum i j + fixed i j

theorem initial_full : ∀ i, initialSum i 21 = capTotal i := by decide +kernel

/-- The argument j counts the groups strictly preceding index j.
Thus R₂₀ is the error at index 21 in this convention. -/
def count (L n : ℕ) (i : Fin 26) (j : ℕ) : ℤ :=
  if j ≤ 21 then initialSum i j
  else if n ≤ j+21 then (L:ℤ)^2 - initialSum i (n-j)
  else parityNear (idealPrefix L n j) (if j ≤ 40 then 1 else (L:ℤ)^2-1)

def discrepancy (L n : ℕ) (i : Fin 26) (j : ℕ) : ℝ :=
  (count L n i j:ℝ) - idealPrefix L n j

def delta (L n : ℕ) (i : Fin 26) (j : ℕ) : ℤ := count L n i (j+1) - count L n i j

variable {L n j : ℕ} {i : Fin 26}

lemma count_zero : count L n i 0 = 0 := by simp [count,initialSum]

lemma Grid.count_end (g : Grid L n i) : count L n i n = (L:ℤ)^2 := by
  have h := g.length
  simp [count, show ¬n ≤ 21 by omega,initialSum]

lemma Grid.ends (g : Grid L n i) : discrepancy L n i 0 = 0 ∧ discrepancy L n i n = 0 := by
  have l := g.large
  have hn := g.length
  simp only [discrepancy,count_zero,g.count_end,Int.cast_zero,Int.cast_pow,Int.cast_natCast,
    nominal_total (by omega : 0 < L) (by omega : 0 < n),sub_self,and_true]
  simp [idealPrefix]

lemma Grid.fixed_delta (g : Grid L n i) (jn : j < n) (cap : levelN n j < 21) :
    delta L n i j = (fixed i (levelN n j):ℤ) := by
  have long := g.length
  unfold delta
  by_cases h : j < 21
  · rw [count,if_pos (by omega),count,if_pos (by omega),levelN,min_eq_left (by omega)]
    simp [initialSum]
  · have h' : n-1-j < 21 := by unfold levelN at cap; omega
    have e : n-j = (n-1-j)+1 := by omega
    have f : n-(j+1) = n-1-j := by omega
    rw [count,if_neg (by omega),if_pos (by omega),count,if_neg (by omega),if_pos (by omega),
      levelN,min_eq_right (by omega),f,e,initialSum]
    push_cast
    ring

lemma rounded (lo : 22 ≤ j) (hi : j+22 ≤ n) :
    |discrepancy L n i j| ≤ 1 ∧
      count L n i j % 2 = (if j ≤ 40 then (1:ℤ) else (L:ℤ)^2-1) % 2 := by
  unfold discrepancy count
  rw [if_neg (by omega),if_neg (by omega)]
  exact ⟨parityNear_range ..,parityNear_mod ..⟩

theorem Grid.error21 (g : Grid L n i) : |discrepancy L n i 21| < 9/2 ∧
    discrepancy L n i (n-21) = -discrepancy L n i 21 := by
  have long := g.length
  have l := g.large
  simp only [discrepancy,count,if_pos (le_refl 21),initial_full,Int.cast_natCast]
  refine ⟨g.first_error,?_⟩
  rw [if_neg (by omega),if_pos (by omega),Nat.sub_sub_self (by omega),initial_full,
    prefix_complement (by omega) (by omega) (by omega)]
  push_cast
  ring

theorem Grid.error (g : Grid L n i) (lo : 21 ≤ j) (hi : j+21 ≤ n) :
    |discrepancy L n i j| ≤ 9/2 := by
  by_cases f : j = 21
  · rw [f]; exact g.error21.1.le
  by_cases s : j = n-21
  · rw [s,g.error21.2,abs_neg]; exact g.error21.1.le
  exact (rounded (L:=L) (i:=i) (j:=j) (n:=n) (by omega) (by omega)).1.trans (by norm_num)

lemma Grid.count_parity (g : Grid L n i) (lo : 21 ≤ j) (hi : j+21 ≤ n) :
    count L n i j % 2 = (if j ≤ 40 then (1:ℤ) else (L:ℤ)^2-1) % 2 := by
  have long := g.length
  have odd := (rows_checked i).2.2.1
  by_cases f : j = 21
  · rw [f,count,if_pos (by omega),initial_full,if_pos (by omega)]
    omega
  by_cases s : j = n-21
  · rw [s,count,if_neg (by omega),if_pos (by omega),Nat.sub_sub_self (by omega),initial_full,
      if_neg (by omega)]
    omega
  exact (rounded (by omega : 22 ≤ j) (by omega : j+22 ≤ n)).2

lemma delta_eq (L n : ℕ) (i : Fin 26) (j : ℕ) :
    (delta L n i j:ℝ) - nominalMass L n j =
      discrepancy L n i (j+1) - discrepancy L n i j := by
  rw [discrepancy,discrepancy,delta,Int.cast_sub,prefix_inc]
  ring

lemma inner_error (inside : 21 < levelN n j) :
    |(delta L n i j:ℝ) - nominalMass L n j| ≤ 2 := by
  unfold levelN at inside
  rw [delta_eq]
  have a := (rounded (L:=L) (i:=i) (n:=n) (by omega : 22 ≤ j) (by omega)).1
  have b := (rounded (L:=L) (i:=i) (n:=n) (by omega : 22 ≤ j+1) (by omega)).1
  exact (abs_sub ..).trans (by linarith only [a,b])

theorem Grid.delta_error (g : Grid L n i) (inside : 21 ≤ levelN n j) :
    |(delta L n i j:ℝ) - nominalMass L n j| ≤ 11/2 := by
  have long := g.length
  unfold levelN at inside
  rw [delta_eq]
  apply (abs_sub ..).trans
  by_cases north : j = 21
  · have a := g.error (j:=j) (by omega) (by omega)
    have b := (rounded (L:=L) (i:=i) (n:=n) (by omega : 22 ≤ j+1) (by omega)).1
    linarith only [a,b]
  · have a := (rounded (L:=L) (i:=i) (n:=n) (by omega : 22 ≤ j) (by omega)).1
    have b := g.error (j:=j+1) (by omega) (by omega)
    linarith only [a,b]

lemma Grid.delta_parity (g : Grid L n i) (inside : 21 ≤ levelN n j) :
    delta L n i j % 2 = if j = 40 then (L:ℤ)^2 % 2 else 0 := by
  unfold levelN at inside
  have e := g.count_parity (j:=j) (by omega) (by omega)
  have f := g.count_parity (j:=j+1) (by omega) (by omega)
  unfold delta
  split_ifs at e f ⊢ <;> omega

end
end SphericalDesigns.Construction.Counts
