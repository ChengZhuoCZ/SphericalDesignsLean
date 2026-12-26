import SphericalDesigns.Counts.Cells

/-! Verified displacement windows, including the unequally split group. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Transition.Geom Transition.Geom.Tables
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 65536

/-- The raw cells are stored in millionths. All 26 input rows are used. -/
theorem certified_windows : ∀ i : Fin 26, ∀ d : Fin 126,
    let r := atRing (grid i) d
    (45 ≤ d.val → r.mx ≤ 7800000 ∧ max |r.yl| |r.yu| ≤ 20000000) ∧
    (d.val = 40 → r.mx ≤ 10000000 ∧ max |r.yl| |r.yu| ≤ 23000000) := by
  decide +kernel

theorem window_mass : ∀ d : Fin 126, 45 ≤ d.val → 790 ≤ integerLow d.val := by decide +kernel

variable {n j L : ℕ} {i : Fin 26} {X Y m : ℝ}

lemma raw_limits {r : Raw} {M B : ℤ} (rep : r.represented X Y)
    (h : r.mx ≤ M ∧ max |r.yl| |r.yu| ≤ B) :
    |X| ≤ (M:ℝ)/10^6 ∧ |Y| ≤ (B:ℝ)/10^6 := by
  have a : -(M:ℝ) ≤ r.xl := by exact_mod_cast (abs_le.mp ((le_max_left ..).trans h.1)).1
  have b : (r.xu:ℝ) ≤ M := by exact_mod_cast (abs_le.mp ((le_max_right ..).trans h.1)).2
  have c : -(B:ℝ) ≤ r.yl := by exact_mod_cast (abs_le.mp ((le_max_left ..).trans h.2)).1
  have d : (r.yu:ℝ) ≤ B := by exact_mod_cast (abs_le.mp ((le_max_right ..).trans h.2)).2
  obtain ⟨u,v,e,f⟩ := rep
  constructor <;> apply abs_le.mpr <;> constructor <;> linarith

theorem far_window {d : Fin 126} (lev : 45 ≤ d.val)
    (rep : (atRing (grid i) d).represented X Y) (hm : (mass0 i d:ℝ) ≤ m) :
    |X/m| ≤ Z ∧ |sqrt (1/4+2*(Y/m)-(X/m)^2)-1/2| ≤ S := by
  have mb : 790 ≤ m := le_trans (by rw [mass0,if_neg (by omega)]; exact_mod_cast window_mass d lev) hm
  have mp : 0 < m := by linarith
  obtain ⟨x,y⟩ := raw_limits rep ((certified_windows i d).1 lev)
  norm_num at x y
  have xb : |X/m| ≤ Z := by
    rw [abs_div,abs_of_pos mp,div_le_iff₀ mp,Z]
    linarith only [mb,x]
  have yb : |Y/m| ≤ 255/10000 := by
    rw [abs_div,abs_of_pos mp,div_le_iff₀ mp]
    linarith only [mb,y]
  have xb2 : (X/m)^2 ≤ Z^2 := by simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) xb 2
  have l := (abs_le.mp yb).1
  have u := (abs_le.mp yb).2
  unfold Z at xb2
  refine ⟨xb,abs_le.mpr ⟨?_,?_⟩⟩
  · rw [le_sub_iff_add_le,S]
    apply Real.le_sqrt_of_sq_le
    linarith only [l,xb2]
  · rw [sub_le_iff_le_add,S]
    apply (Real.sqrt_le_iff).mpr
    exact ⟨by norm_num,by linarith only [u,sq_nonneg (X/m)]⟩

lemma spread_at40 {d : Fin 126} (lev : d.val = 40)
    (rep : (atRing (grid i) d).represented X Y) (hm : (mass0 i d:ℝ) ≤ m) :
    680 < m ∧ 2/5 < sqrt (1/4+2*(Y/m)-(X/m)^2) ∧
      |X/m|+sqrt ((m+1)/(m-1))*sqrt (1/4+2*(Y/m)-(X/m)^2) < 62/100 := by
  have ck := all_grid i d
  have mo := all_monomials i d
  have ck' : (atRing (grid i) d).checkCell (mass0 i d) 40 := lev ▸ ck
  have mo' : (atRing (grid i) d).monomialCell (mass0 i d) 40 := lev ▸ mo
  obtain ⟨mlo,b⟩ := Raw.spread40 ck' mo' rep hm
  obtain ⟨x,y⟩ := raw_limits rep ((certified_windows i d).2 lev)
  norm_num at x y
  have mp : 0 < m := by linarith
  have xb : |X/m| ≤ 15/1000 := by
    rw [abs_div,abs_of_pos mp,div_le_iff₀ mp]
    linarith only [x,mlo]
  have yb : |Y/m| ≤ 34/1000 := by
    rw [abs_div,abs_of_pos mp,div_le_iff₀ mp]
    linarith only [y,mlo]
  have xb2 : (X/m)^2 ≤ (15/1000:ℝ)^2 := by simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) xb 2
  refine ⟨mlo,Real.lt_sqrt_of_sq_lt ?_,b⟩
  linarith only [xb2,(abs_le.mp yb).1]

end
end SphericalDesigns.Construction.Counts
