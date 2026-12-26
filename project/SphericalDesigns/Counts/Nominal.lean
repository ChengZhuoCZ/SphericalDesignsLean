import SphericalDesigns.Counts.Parameters

/-! Exact nominal prefixes, reflection, and a lower bound before rounding. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Mask.Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 700000

def step (n : ℕ) : ℝ := π / (2*((2*n+1:ℕ):ℝ))
def idealPrefix (L n j : ℕ) : ℝ := ∑ u ∈ range j, nominalMass L n u

variable {L n j : ℕ} {i : Fin 26}

lemma step_identity (n : ℕ) : (4*(n:ℝ)+2)*step n = π := by
  have d : 0 < ((2*n+1:ℕ):ℝ) := by positivity
  rw [show 4*(n:ℝ)+2 = 2*((2*n+1:ℕ):ℝ) by push_cast; ring]
  exact mul_div_cancel₀ _ (by positivity)

lemma step_cos (hn : 0 < n) : 0 < cos (step n) := by
  have np : 0 < (n:ℝ) := by exact_mod_cast hn
  have pos : 0 < step n := by unfold step; positivity
  apply cos_pos_of_mem_Ioo
  constructor
  · linarith only [pos,pi_pos]
  · linarith only [step_identity n,mul_pos np pos]

lemma center_eq (L n j : ℕ) :
    centerAt L (2*n+1) j = mesh L (2*n+1)*((j:ℝ)+3/4) := by
  unfold centerAt
  ring

lemma center_angle (lp : 0 < L) (n j : ℕ) :
    centerAt L (2*n+1) j/L = (4*(j:ℝ)+3)*step n := by
  have p : 0 < (L:ℝ) := by exact_mod_cast lp
  rw [center_eq]
  unfold step mesh Tperiod
  field_simp
  ring

lemma nominal_angle (lp : 0 < L) (n j : ℕ) :
    nominalMass L n j = 2*(L:ℝ)^2*sin (step n)*sin ((4*(j:ℝ)+3)*step n) := by
  have p : 0 < (L:ℝ) := by exact_mod_cast lp
  have e : mesh L (2*n+1)/(4*(L:ℝ)) = step n := by
    unfold mesh Tperiod step
    field_simp
    ring
  rw [nominalMass, centerWeight, wScale, e, center_angle lp]
  ring

lemma prefix_inc (L n j : ℕ) : idealPrefix L n (j+1) = idealPrefix L n j + nominalMass L n j :=
  sum_range_succ _ _

theorem telescoping (lp : 0 < L) (n j : ℕ) :
    2*cos (step n)*idealPrefix L n j =
      (L:ℝ)^2 * (cos (step n) - cos ((4*(j:ℝ)+1)*step n)) := by
  induction j with
  | zero => simp [idealPrefix]
  | succ j ih =>
    let a := step n
    have h := Real.cos_sub_cos ((4*(j:ℝ)+1)*a) ((4*(j:ℝ)+5)*a)
    rw [show (((4*(j:ℝ)+1)*a)+((4*(j:ℝ)+5)*a))/2 = (4*(j:ℝ)+3)*a by ring,
      show (((4*(j:ℝ)+1)*a)-((4*(j:ℝ)+5)*a))/2 = -(2*a) by ring,
      sin_neg,sin_two_mul] at h
    rw [prefix_inc,mul_add,ih,nominal_angle lp,Nat.cast_succ,
        show 4*((j:ℝ)+1)+1 = 4*(j:ℝ)+5 by ring]
    dsimp only [a] at h
    linarith only [congrArg (fun x => (L:ℝ)^2 * x) h]

theorem prefix_complement (lp : 0 < L) (hn : 0 < n) (hj : j ≤ n) :
    idealPrefix L n (n-j) = (L:ℝ)^2 - idealPrefix L n j := by
  apply mul_left_cancel₀ (mul_pos (by norm_num : (0:ℝ) < 2) (step_cos hn)).ne'
  rw [mul_sub,telescoping lp,telescoping lp,Nat.cast_sub hj]
  have e : (4*((n:ℝ)-j)+1)*step n = π - (4*(j:ℝ)+1)*step n := by
    linarith only [step_identity n]
  rw [e,cos_pi_sub]
  ring

theorem nominal_total (lp : 0 < L) (hn : 0 < n) : idealPrefix L n n = (L:ℝ)^2 := by
  simpa [idealPrefix] using prefix_complement lp hn (Nat.zero_le n)

theorem center_reflect (lp : 0 < L) (jn : j < n) :
    centerWeight L n (n-1-j) = centerWeight L n j := by
  unfold centerWeight wScale
  rw [center_angle lp,center_angle lp,Nat.cast_sub (by omega),Nat.cast_sub (by omega : 1 ≤ n),
    Nat.cast_one]
  have e : (4*((n:ℝ)-1-j)+3)*step n = π - (4*(j:ℝ)+3)*step n := by
    linarith only [step_identity n]
  rw [e,sin_pi_sub]

lemma level_weight (lp : 0 < L) (jn : j < n) :
    centerWeight L n j = centerWeight L n (levelN n j) := by
  by_cases h : j ≤ n-1-j
  · rw [levelN,min_eq_left h]
  · rw [levelN,min_eq_right (le_of_not_ge h),center_reflect lp jn]

/-- A coarse chord estimate suffices to rule out empty or very small
polygons. Sharper estimates for correcting the moments can use the same
integer differences. -/
theorem Grid.away_mass (g : Grid L n i) (jn : j < n) (int : 21 ≤ levelN n j) :
    180 ≤ nominalMass L n j := by
  have l := g.large
  have lp : 0 < L := by omega
  have p : 0 < (L:ℝ) := by exact_mod_cast lp
  let d := levelN n j
  let H := mesh L (2*n+1)
  obtain ⟨hl,hu⟩ := g.spacing
  have dm : (21:ℝ) ≤ d := by exact_mod_cast int
  have small : 2*d+1 ≤ n := by dsimp [d,levelN]; omega
  have dr : 2*(d:ℝ)+1 ≤ n := by exact_mod_cast small
  have sp : 0 < step n := by unfold step; positivity
  have ua : centerAt L (2*n+1) d/L ≤ π/2 := by
    rw [center_angle lp]
    linarith only [step_identity n,mul_le_mul_of_nonneg_right dr sp.le]
  have wc : 128 ≤ centerAt L (2*n+1) d := by
    rw [center_eq]
    have z := mul_le_mul_of_nonneg_left dm (show 0 ≤ H by unfold H; linarith)
    unfold H at z
    linarith only [hl,z]
  have cp : 0 ≤ centerAt L (2*n+1) d/L := div_nonneg (by linarith) p.le
  have chord := Real.mul_le_sin cp ua
  have rat : 1/2 ≤ 2/π := (le_div_iff₀ pi_pos).mpr (by linarith only [pi_lt_four])
  have wm : 64 ≤ centerWeight L n d := by
    unfold centerWeight wScale
    have lo := (mul_le_mul_of_nonneg_right rat cp).trans chord
    have e : (L:ℝ)*(1/2*(centerAt L (2*n+1) d/L)) = centerAt L (2*n+1) d/2 := by field_simp
    linarith only [e,wc,mul_le_mul_of_nonneg_left lo p.le]
  have sn := (mass_sinc (by exact_mod_cast l : 950 ≤ (L:ℝ)) (by linarith only [hl])
    (by linarith only [hu] : mesh L (2*n+1) ≤ 6)).1
  rw [nominalMass,level_weight lp jn]
  exact le_trans (by norm_num : (180:ℝ) ≤ 2.9*64)
    (mul_le_mul (by linarith only [hl,sn]) wm (by norm_num) (by linarith only [hl,sn]))

end
end SphericalDesigns.Construction.Counts
