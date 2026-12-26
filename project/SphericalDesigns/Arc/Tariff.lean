import SphericalDesigns.Arc.Physical

/-! Weights in the physical signed sum. The level-40 estimate takes
the lesser of two signed products so it applies even for unequal
populations. The polar single uses only its average. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Low Staggered SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1350000

def single (d m q : ℕ) := 2*(q:ℝ) * singleWeight d q (m+1)
def tariff (r : Fin 4) (d m q p : ℕ) (e i : Bool) :=
  if d < start r then
    if d = 0 then (if i then 0 else single d m q)
    else if d = 40 then 2*min (single d m q) (single d m p)
    else 4*q*pairWeight d q (m+1) (!e) i
  else 4*q*share r d

def bill (r : Fin 4) (d m q p : ℕ) (x y : Bool → ℝ) :=
  both (fun e i => tariff r d m q p e i * pm i (x e) (y e)^2)

lemma equal_energy (x y : ℝ) :
    pm false x y ^ 2 + pm true x y ^ 2 = (x^2+y^2)/2 := by
  simp [pm];ring

lemma single_eq (d m q : ℕ) (x : Bool → ℝ) :
    solo d q (m+1) (x false) (x true) = single d m q * (x false ^ 2 + x true ^ 2) := by
  simp only [solo,siteNorm,Complex.norm_real,norm_eq_abs,sq_abs,single]
  ring

lemma pair_eq (d m q : ℕ) (b : Bool) (x y : ℝ) :
    pairScore d q (m+1) b x y = pairWeight d q (m+1) b false * pm false x y ^ 2 +
      pairWeight d q (m+1) b true * pm true x y ^ 2 := by
  simp only [pairScore,pm,Bool.false_eq_true,if_false,if_true,←sub_eq_add_neg,
    ←Complex.ofReal_add,←Complex.ofReal_sub,show (2:ℂ)=((2:ℝ):ℂ) by norm_num,
    ←Complex.ofReal_div,Complex.norm_real,norm_eq_abs,sq_abs]

lemma single_lower (r : Fin 4) (m q : ℕ) (x : Bool → ℝ) :
    bill r 0 m q 0 x x = signedRow 0 q 0 (m+1) (x false) (x true) (x false) (x true) := by
  have u : 0 < start r := lt_of_lt_of_le (by decide) (start_min r)
  rw [bill,both_eq,signedRow,if_pos (Or.inl rfl),single_eq,single_eq]
  simp only [two,tariff,if_pos u,if_true,Bool.false_eq_true,if_false,pm,single,Nat.cast_zero]
  ring

lemma separate_lower (r : Fin 4) (m q p : ℕ) (x y : Bool → ℝ) :
    bill r 40 m q p x y ≤ signedRow 40 q p (m+1) (x false) (x true) (y false) (y true) := by
  have u : 40 < start r := lt_of_lt_of_le (by decide) (start_min r)
  rw [bill,both_eq,signedRow,if_pos (Or.inr rfl),single_eq,single_eq]
  let a := single 40 m q
  let c := single 40 m p
  have l := mul_le_mul_of_nonneg_right (min_le_left a c) (add_nonneg (sq_nonneg (x false)) (sq_nonneg (x true)))
  have h := mul_le_mul_of_nonneg_right (min_le_right a c) (add_nonneg (sq_nonneg (y false)) (sq_nonneg (y true)))
  simp only [two,tariff,if_pos u,if_true,if_neg (by decide : 40 ≠ 0),←mul_add,equal_energy]
  dsimp only [a,c] at l h
  linarith only [l,h]

lemma regular_eq {d : ℕ} {r : Fin 4} (u : d < start r) (l : d ≠ 0) (w : d ≠ 40)
    (m q p : ℕ) (x y : Bool → ℝ) :
    bill r d m q p x y = signedRow d q p (m+1) (x false) (x true) (y false) (y true) := by
  rw [bill,both_eq,signedRow,if_neg (not_or.mpr ⟨l,w⟩),pair_eq,pair_eq]
  simp only [two,tariff,if_pos u,if_neg l,if_neg w,Bool.not_true,Bool.not_false]
  ring

lemma outer_eq_bill {d : ℕ} {r : Fin 4} (u : start r ≤ d)
    (m q p : ℕ) (x y : Bool → ℝ) :
    bill r d m q p x y =
      share r d * (2*q*(x false ^ 2 + x true ^ 2 + (y false ^ 2 + y true ^ 2))) := by
  rw [bill,both_eq]
  simp only [two,tariff,if_neg (not_lt.mpr u),←mul_add,equal_energy]
  ring

variable {m k L n d : ℕ} {row : Fin 26} {a c : ℕ → ℝ} {south : Bool} {r : Fin 4}

def endsMatch (n : ℕ) (a c : ℕ → ℝ) := ∀ j < n, levelN n j = 0 → a j = c j

lemma endsMatch_true (L n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) :
    endsMatch n (Counts.ordinate L n row X Y true) (Counts.ordinate L n row X Y false) := by
  intro j _ e
  simp [Counts.ordinate,Counts.plusOffset,Counts.minusOffset,e,Counts.half_zero]

lemma bill_le (g : Counts.Grid L n row) (big : 1000 ≤ L) (matched : endsMatch n a c)
    (hd : d < endAt r) (m : ℕ) (v : Fin (k+1) → ℝ) (south : Bool) :
    let j := site n south d
    bill r d m (Counts.q L n row j) (Counts.p L n row j)
      (fun e => comp m L v e (a j)) (fun e => comp m L v e (c j)) ≤
      localRow r n (realRow L n row a c m v) (plain L n row a c m v) south d := by
  intro j
  have hn := size_n g big
  have cap := (start_end r).2
  have dn : d < n := by omega
  by_cases u : d < start r
  · have lev : levelN n j = d := by rw [site_level dn,levelN,min_eq_left (by omega)]
    change _ ≤ earmark r d (realRow _ _ _ _ _ _ _ j) _
    rw [earmark,if_pos u,realRow,lev]
    by_cases z : d = 0
    · rw [z] at lev ⊢
      rw [(g.sizes (site_lt dn south)).1 lev |>.2,← matched j (site_lt dn south) lev]
      exact (single_lower r m _ _).le
    by_cases w : d = 40
    · rw [w]
      exact separate_lower r m _ _ _ _
    exact (regular_eq u z w m _ _ _ _).le
  · rw [outer_eq_bill (not_lt.mp u),localRow,earmark,if_neg u]
    exact le_rfl

end
end SphericalDesigns.Construction.Arc
