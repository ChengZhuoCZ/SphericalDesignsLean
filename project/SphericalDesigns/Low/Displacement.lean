import SphericalDesigns.Low.Prices

/-! The common 0.026 displacement estimate for both low-frequency
windows follows directly from the original raw boxes. -/
namespace SphericalDesigns.Construction.Low
open Real Transition.Geom Transition.Geom.Tables SphericalDesigns.Mask.Tail SphericalDesigns.Wind Counts
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 32768

theorem boxes : ∀ i : Fin 26, ∀ d : Fin 126, 110 ≤ d.val →
    let r := atRing (grid i) d
    r.mx ≤ 7800000 ∧ max |r.yl| |r.yu| ≤ 18500000 := by decide +kernel

variable {L n j : ℕ} {row : Fin 26} {X Y : ℕ → ℝ} {i : Fin 4}

lemma size (g : Grid L n row) (large : 1000 ≤ L) (k : keptAt i n j) :
    1780 ≤ (mass L n row j:ℝ) := by
  have lo : 605 ≤ centerWeight L n j := by
    have w := weight_min k g.spacing.1 large
    unfold minW at w
    split at w <;> linarith only [w]
  obtain ⟨_,e,h,_⟩ := g.counts.large_center g.large g.spacing.1
    (g.spacing.2.trans (by norm_num)) k.1 (by linarith only [lo])
  rw [← split_sum,e,Nat.cast_add]
  linarith only [lo,h]

lemma fine {x y m : ℝ} (hm : 1780 ≤ m) (x0 : |x| ≤ 7800000/10^6)
    (y0 : |y| ≤ 18500000/10^6) :
    |x/m| + |sqrt (1/4+2*(y/m)-(x/m)^2)-1/2| ≤ 26/1000 := by
  have mp : 0 < m := by linarith only [hm]
  have a : |x/m| ≤ 44/10000 := by
    rw [abs_div,abs_of_pos mp,div_le_iff₀ mp]
    linarith only [hm,x0]
  have b : |y/m| ≤ 104/10000 := by
    rw [abs_div,abs_of_pos mp,div_le_iff₀ mp]
    linarith only [hm,y0]
  have c := pow_le_pow_left₀ (abs_nonneg _) a 2
  rw [sq_abs] at c
  let v := 1/4+2*(y/m)-(x/m)^2
  have sl : 4784/10000 ≤ sqrt v := by
    apply Real.le_sqrt_of_sq_le
    dsimp only [v]
    linarith only [c,(abs_le.mp b).1]
  have su : sqrt v ≤ 5216/10000 := by
    apply Real.sqrt_le_iff.mpr
    dsimp only [v]
    exact ⟨by norm_num, by linarith only [sq_nonneg (x/m),(abs_le.mp b).2]⟩
  have t : |sqrt v-1/2| ≤ 216/10000 := abs_le.mpr ⟨by linarith only [sl],by linarith only [su]⟩
  change |x/m| + |sqrt v-1/2| ≤ _
  linarith only [a,t]

def Close (i : Fin 4) (L n : ℕ) (a b : ℕ → ℝ) : Prop :=
  ∀ j, keptAt i n j →
    |a j - (centerAt L (2*n+1) j+1/2)| ≤ 26/1000 ∧
    |b j - (centerAt L (2*n+1) j-1/2)| ≤ 26/1000

theorem close (g : Grid L n row) (large : 1000 ≤ L) (B : InCells row n X Y) (i : Fin 4) :
    Close i L n (ordinate L n row X Y true) (ordinate L n row X Y false) := by
  intro j k
  have lev := (start_min i).trans k.2
  have clip : 110 ≤ (clipped n j).val := by simp [clipped,lev]
  obtain ⟨hx,hy⟩ := raw_limits (B j k.1) (boxes row _ clip)
  rw [orient_abs] at hx
  norm_num only [Int.cast_ofNat] at hx hy
  have h := fine (x:=X j) (y:=Y j) (size g large k) (by linarith only [hx]) (by linarith only [hy])
  have even : ¬uneven (levelN n j) (mass L n row j) := by
    intro e
    have := (g.uneven_location k.1 e).2
    omega
  let Z := z (mass L n row j) (X j)
  let A := halfSpace (levelN n j) (mass L n row j) (X j) (Y j)
  have e : |Z| + |A-1/2| ≤ 26/1000 := by
    simp only [Z,A,halfSpace,varianceInput,if_neg (show levelN n j ≠ 0 by omega)]
    exact h
  simp only [ordinate,plusOffset,minusOffset,if_true,Bool.false_eq_true,if_false,if_neg even]
  constructor
  · rw [show centerAt L (2*n+1) j+(Z+A)-(centerAt L (2*n+1) j+1/2)=Z+(A-1/2) by ring]
    exact (abs_add_le ..).trans e
  · rw [show centerAt L (2*n+1) j+(Z+ -A)-(centerAt L (2*n+1) j-1/2)=Z-(A-1/2) by ring]
    exact (abs_sub ..).trans e

end
end SphericalDesigns.Construction.Low
