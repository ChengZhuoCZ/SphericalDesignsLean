import SphericalDesigns.Arc.Coordinates

/-! Main text p. 22. Bounds on the integer mass and the group center
factor, in the coordinate of either pole, including sites beyond the equator. -/
namespace SphericalDesigns.Construction.Arc
open Real Set Low SphericalDesigns.Mask.Tail SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1200000

def argument (d : ℕ) := (1001/1000:ℝ)*c0 d/1000
def floorSinc (d : ℕ) := sinc (argument d)
def massSlack (d : ℕ) := if d = 21 then (11/2:ℝ) else 2
def massLo (d : ℕ) := 2961/1000*c0 d*floorSinc d - massSlack d
def massHi (d : ℕ) := 2974/1000*c0 d + massSlack d

variable {L n d : ℕ} {row : Fin 26}

lemma c0_pos (d : ℕ) : 0 < c0 d := by unfold c0; positivity

lemma arg_mem (h : d < 304) : argument d ∈ Ioc 0 (97/50:ℝ) := by
  have p := c0_pos d
  have u : (d:ℝ) ≤ 303 := by exact_mod_cast (show d ≤ 303 by omega)
  unfold argument
  refine ⟨by positivity,?_⟩
  unfold c0
  linarith only [u]

lemma floorSinc_pos (h : d < 304) : 0 < floorSinc d := by
  obtain ⟨l,r⟩ := arg_mem h
  rw [floorSinc,sinc_of_ne_zero l.ne']
  exact div_pos (sin_pos_of_pos_of_lt_pi l (by linarith only [r,pi_gt_three])) l

lemma sinc_center (g : Counts.Grid L n row) (big : 1000 ≤ L) (h : d < 304) :
    floorSinc d ≤ sinc (angle L n (c0 d)) ∧ sinc (angle L n (c0 d)) ≤ 1 := by
  have p := c0_pos d
  obtain ⟨a,b⟩ := (near_center ..).bounded g big h
  refine ⟨Transition.decreasing_sinc ⟨a,by linarith only [b]⟩ (arg_mem h) ?_,sinc_le_one _⟩
  have bp := (beta g).1
  have bu := (beta g).2.1
  norm_num [Transition.inflation] at bu
  exact div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right bu p.le)
    (by norm_num) (by exact_mod_cast big)

lemma nominal_factor (g : Counts.Grid L n row) :
    let h := mesh L (2*n+1)
    2961/1000 ≤ 2*L*sin (h/(4*L))*β L n ∧ 2*L*sin (h/(4*L))*β L n ≤ 2974/1000 := by
  intro h
  have hp : 0 < h := g.mesh_product.1
  obtain ⟨a,b⟩ : 5929/1000 ≤ h ∧ h ≤ 5941/1000 := g.spacing
  have l : (950:ℝ) ≤ L := by exact_mod_cast g.large
  obtain ⟨u,v⟩ := mass_sinc l hp.le (by linarith only [b])
  change _ ≤ _*(h/(5935/1000)) ∧ _*(h/(5935/1000)) ≤ _
  have q := (sq_le_sq₀ (by norm_num) hp.le).mpr a
  have r := (sq_le_sq₀ hp.le (by norm_num)).mpr b
  constructor
  · linarith only [mul_le_mul_of_nonneg_right u hp.le,q]
  · linarith only [mul_le_mul_of_nonneg_right v hp.le,r]

lemma nominal_eq (g : Counts.Grid L n row) (hd : d < n) (south : Bool) :
    nominalMass L n (site n south d) =
    (2*L*sin (mesh L (2*n+1)/(4*L))*β L n)*c0 d*sinc (angle L n (c0 d)) := by
  have pos := g.positive
  have aw : 0 < angle L n (c0 d) := div_pos (mul_pos (beta g).1 (c0_pos d)) pos
  have h : centerWeight L n (site n south d) = centerWeight L n d := by
    cases south
    · rfl
    · exact Counts.center_reflect (by exact_mod_cast pos) hd
  rw [nominalMass,h,centerWeight,SphericalDesigns.Mask.Coefficients.wScale,←beta_c0,sinc_of_ne_zero aw.ne',angle]
  have bp := (beta g).1
  have cp := c0_pos d
  field_simp

lemma mass_error (g : Counts.Grid L n row) (big : 1000 ≤ L) (hl : 21 ≤ d)
    (h : d < 304) (south : Bool) :
    let j := site n south d
    |(Counts.mass L n row j:ℝ) - nominalMass L n j| ≤ massSlack d := by
  intro j
  have hn := size_n g big
  have dn : d < n := by omega
  rw [g.mass_real (site_lt dn south)]
  have le : levelN n (site n south d) = min d (n-1-d) := site_level dn south
  unfold massSlack
  split
  · exact g.delta_error (by omega)
  · exact Counts.inner_error (by omega)

theorem mass_interval (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (hl : 21 ≤ d) (h : d < 304) (south : Bool) :
    let j := site n south d
    massLo d ≤ (Counts.mass L n row j:ℝ) ∧ (Counts.mass L n row j:ℝ) ≤ massHi d := by
  have hn := size_n g big
  have p := c0_pos d
  have q := floorSinc_pos h
  obtain ⟨l,u⟩ := nominal_factor g
  obtain ⟨b,c⟩ := sinc_center g big h
  have lo := mul_le_mul (mul_le_mul_of_nonneg_right l p.le) b q.le
    (mul_nonneg ((by norm_num : (0:ℝ) ≤ 2961/1000).trans l) p.le)
  have hi := mul_le_mul (mul_le_mul_of_nonneg_right u p.le) c (q.le.trans b) (by positivity)
  obtain ⟨a,f⟩ := abs_le.mp (mass_error g big hl h south)
  rw [nominal_eq g (by omega : d < n) south] at a f
  dsimp only [massLo,massHi]
  constructor <;> linarith only [a,f,lo,hi]

end
end SphericalDesigns.Construction.Arc

