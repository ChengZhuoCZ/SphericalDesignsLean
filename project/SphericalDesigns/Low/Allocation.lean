import SphericalDesigns.Low.Channels

/-! Page 20 allocation with two explicit polar ends. The far portions
of the two polar intervals may overlap for the larger orders. -/
namespace SphericalDesigns.Construction.Low
open Real Finset Transition Staggered SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 950000

def share (i : Fin 4) (d : ℕ) : ℝ :=
  (if i.val < 3 then 40/100 else 18/100) * min 1 ((((endAt i-d:ℕ):ℝ)/15)^6)

def earmark (i : Fin 4) (d : ℕ) (S E : ℝ) : ℝ :=
  if d < start i then S else share i d * E

variable {L n j m k : ℕ} {i : Fin 4} {row : Fin 26} {a b : ℕ → ℝ}

lemma size_n (g : Counts.Grid L n row) (big : 1000 ≤ L) : 528 ≤ n := by
  have lp : 0 < (L:ℝ) := g.positive
  have h := g.ratios.2.1
  rw [le_div_iff₀ (by norm_num),le_div_iff₀ lp] at h
  have l : (1000:ℝ) ≤ L := by exact_mod_cast big
  have e : (1057:ℝ) ≤ ((2*n+1:ℕ):ℝ) := by linarith only [h,l]
  have y : 1057 ≤ 2*n+1 := by exact_mod_cast e
  omega

lemma share_zero (h : endAt i ≤ j) : share i j = 0 := by
  simp [share,Nat.sub_eq_zero_of_le h]

lemma share_le (i : Fin 4) (j : ℕ) :
    share i j ≤ if i.val < 3 then 40/100 else 18/100 := by
  unfold share
  exact mul_le_of_le_one_right (by split <;> norm_num) (min_le_left ..)

lemma start_end (i : Fin 4) : start i ≤ endAt i ∧ start i + endAt i ≤ 528 := by
  unfold start endAt
  split <;> decide

lemma outside {d : ℕ} (h : endAt i ≤ d) (S E : ℝ) : earmark i d S E = 0 := by
  simp [earmark,not_lt.mpr ((start_end i).1.trans h),share_zero h]

lemma taper (h : 528 ≤ n) (j0 : j < n) (i : Fin 4) :
    share i j + share i (n-1-j) + (omegaV i:ℝ) ≤ 6/10 := by
  have e := share_le i j
  have f := share_le i (n-1-j)
  unfold omegaV
  by_cases s : i.val < 3
  · rw [if_pos s] at e f ⊢
    push_cast
    rcases le_total (endAt i) j with a|a
    · rw [share_zero a]
      linarith only [f]
    · have d : endAt i = 244 := if_pos s
      rw [share_zero (i:=i) (show endAt i ≤ n-1-j by omega)]
      linarith only [e]
  · rw [if_neg s] at e f ⊢
    push_cast
    linarith only [e,f]

lemma divide_point (h : 528 ≤ n) (j0 : j < n) (i : Fin 4) (S E : ℝ) (pos : 0 ≤ E)
    (flat : keptAt i n j → S = 6/10*E) :
    earmark i j S E + earmark i (n-1-j) S E +
      (omegaV i:ℝ)*(if keptAt i n j then E else 0) ≤ S := by
  have cap := (start_end i).2
  by_cases k : keptAt i n j
  · obtain ⟨a,b⟩ := le_min_iff.mp k.2
    rw [if_pos k,earmark,earmark,if_neg (not_lt.mpr a),if_neg (not_lt.mpr b),flat k]
    linarith only [mul_le_mul_of_nonneg_right (taper h j0 i) pos]
  · rw [if_neg k,mul_zero,add_zero]
    have low : min j (n-1-j) < start i := lt_of_not_ge fun u => k ⟨j0,u⟩
    rcases min_lt_iff.mp low with l|l
    · rw [outside (show endAt i ≤ n-1-j by omega),earmark,if_pos l,add_zero]
    · rw [outside (show endAt i ≤ j by omega),earmark,if_pos l,zero_add]

lemma flat_pair {d q m : ℕ} (lev : 110 ≤ d) (mp : 0 < m) (q0 : 100*m ≤ 22*q)
    (b : Bool) (x y : ℂ) :
    pairScore d q m b x y = 3/10*(‖x‖^2+‖y‖^2) := by
  have rad : radius q m = m := by
    rw [radius_small (by omega) (by omega),min_eq_left (by omega)]
  have u : nearRule d q m := Or.inr (by rw [if_neg (by omega : d ≠ 1)]; exact q0)
  simp only [pairScore,pairWeight,rad,if_neg mp.ne',if_pos u,nearestWeight,ite_true]
  linarith only [sum_half_energy x y]

lemma flat_row {d q p m : ℕ} (lev : 110 ≤ d) (mp : 0 < m) (q0 : 100*m ≤ 22*q)
    (x y z t : ℂ) :
    signedRow d q p m x y z t = 6/10 * (2*q*(siteNorm x y+siteNorm z t)) := by
  rw [signedRow,if_neg (by omega : ¬(d=0 ∨ d=40)),flat_pair lev mp q0,flat_pair lev mp q0]
  unfold siteNorm
  ring

def charged (i : Fin 4) (n : ℕ) (S E : ℕ → ℝ) (south : Bool) : ℝ :=
  ∑ j ∈ range n, earmark i (if south then n-1-j else j) (S j) (E j)

theorem divide (h : 528 ≤ n) (i : Fin 4) (S E : ℕ → ℝ) (pos : ∀ j, 0 ≤ E j)
    (flat : ∀ j, keptAt i n j → S j = 6/10*E j) :
    charged i n S E false + charged i n S E true +
      (omegaV i:ℝ)*(∑ j ∈ live i n, E j) ≤ ∑ j ∈ range n, S j := by
  have seteq : live i n = (range n).filter (keptAt i n) := by
    ext j
    rw [mem_live,mem_filter,mem_range]
    exact ⟨fun p => ⟨p.1,p⟩,And.right⟩
  simp only [charged,Bool.false_eq_true,if_false,if_true,seteq,sum_filter,mul_sum,←sum_add_distrib]
  exact sum_le_sum fun j jn => divide_point h (mem_range.mp jn) i _ _ (pos j) (flat j)

end
end SphericalDesigns.Construction.Low
