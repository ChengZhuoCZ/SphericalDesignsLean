import SphericalDesigns.Arc.Allocation
import SphericalDesigns.UniformSinc

/-! Conversion from global ordinates to the scale of the arc matrices.
Use the group center as reference point for every relative multiplier. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Set Low SphericalDesigns.Mask.Tail SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1200000

def c0 (d : ℕ) := (5935/1000:ℝ)*((d:ℝ)+3/4)
def relative (L n : ℕ) (south : Bool) (a : ℝ) := turn L south a / β L n
def angle (L n : ℕ) (x : ℝ) := β L n*x / L
def common (L n d : ℕ) (e : Bool) := if e then (sinc (angle L n (c0 d)))⁻¹ else 1
def epsilon (e : Bool) := if e then (1/1000:ℝ) else 0
def adjust (L n d : ℕ) (e : Bool) (x : ℝ) :=
  if e then (sinc (angle L n (c0 d))) / sinc (angle L n x) else 1

variable {L n d : ℕ} {row : Fin 26} {south : Bool} {x a : ℝ}

lemma site_lt (h : d < n) (south : Bool) : site n south d < n := by
  unfold site;split <;> omega

lemma site_level (h : d < n) (south : Bool) : levelN n (site n south d) = levelN n d := by
  unfold site levelN;split <;> omega

lemma site_recover (h : d < n) (south : Bool) : site n south (site n south d) = d := by
  unfold site;split <;> omega

lemma beta_c0 (L n d : ℕ) : β L n*c0 d = centerAt L (2*n+1) d := by
  rw [Counts.center_eq,β,c0]
  ring

lemma turn_center (h : d < n) (L : ℕ) (south : Bool) :
    turn L south (centerAt L (2*n+1) (site n south d)) = β L n*c0 d := by
  rw [beta_c0]
  cases south
  · rfl
  · simp only [turn,site,if_true,Counts.center_eq,Nat.cast_sub (by omega : d ≤ n-1),
      Nat.cast_sub (by omega : 1 ≤ n),Nat.cast_one]
    unfold mesh Tperiod
    push_cast
    field_simp
    ring

lemma twice (L : ℕ) (south : Bool) (x : ℝ) : turn L south (turn L south x) = x := by
  cases south <;> simp [turn]

lemma relative_turn (g : Counts.Grid L n row) (south : Bool) (a : ℝ) :
    turn L south (β L n*relative L n south a) = a := by
  rw [relative,mul_div_cancel₀ _ (beta g).1.ne',twice]

def Near (L n d : ℕ) (x : ℝ) := |β L n*x - β L n*c0 d| ≤ 9/10

lemma near_of (g : Counts.Grid L n row) (dn : d < n)
    (h : |a-centerAt L (2*n+1) (site n south d)| ≤ 9/10) :
    Near L n d (relative L n south a) := by
  rw [Near,relative,mul_div_cancel₀ _ (beta g).1.ne',←turn_center dn L south]
  cases south
  · exact h
  · simp only [turn,if_true,sub_sub_sub_cancel_left,abs_sub_comm]
    exact h

lemma distance (g : Counts.Grid L n row) (hd : d < 304) :
    4 ≤ β L n*c0 d ∧ β L n*c0 d ≤ 1810 := by
  rw [beta_c0,Counts.center_eq]
  have h : (d:ℝ) ≤ 303 := by exact_mod_cast (show d ≤ 303 by omega)
  constructor
  · exact le_trans (by norm_num : (4:ℝ) ≤ 5929/1000 * (0+3/4))
      (mul_le_mul g.spacing.1 (by simp) (by norm_num) g.mesh_product.1.le)
  · exact (mul_le_mul g.spacing.2 (add_le_add_right h (3/4:ℝ)) (by positivity)
      (by norm_num)).trans (by norm_num)

lemma Near.bounded (ne : Near L n d x) (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (hd : d < 304) : angle L n x ∈ Ioc 0 (46/25:ℝ) := by
  obtain ⟨l,r⟩ := abs_le.mp ne
  obtain ⟨u,v⟩ := distance g hd
  have l0 : (1000:ℝ) ≤ L := by exact_mod_cast big
  exact ⟨div_pos (by linarith only [l,u]) g.positive,
    (div_le_iff₀ g.positive).mpr (by linarith only [r,v,l0])⟩

lemma Near.positive (ne : Near L n d x) (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (hd : d < 304) : 0 < sinc (angle L n x) := by
  obtain ⟨l,r⟩ := ne.bounded g big hd
  rw [sinc_of_ne_zero l.ne']
  exact div_pos (sin_pos_of_pos_of_lt_pi l (by linarith only [r,pi_gt_three])) l

lemma near_center (L n d : ℕ) : Near L n d (c0 d) := by norm_num [Near]

theorem Near.error (ne : Near L n d x) (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (hd : d < 304) (e : Bool) : |adjust L n d e x - 1| ≤ epsilon e := by
  cases e
  · simp [adjust,epsilon]
  · have u := ne.bounded g big hd
    have a := (near_center ..).bounded g big hd
    have dist : |angle L n x-angle L n (c0 d)| ≤ (9/10)/L := by
      rw [angle,angle,←sub_div,abs_div,abs_of_pos g.positive]
      exact div_le_div_of_nonneg_right ne g.positive.le
    have t := relative_sinc u a (by exact_mod_cast big) dist
    rw [adjust,if_pos rfl,sinc_of_ne_zero a.1.ne',sinc_of_ne_zero u.1.ne',
      div_div_eq_mul_div,epsilon,if_pos rfl]
    rw [div_div_eq_mul_div] at t
    convert t.le using 3
    ring

end
end SphericalDesigns.Construction.Arc
