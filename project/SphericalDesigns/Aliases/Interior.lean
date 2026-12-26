import SphericalDesigns.Aliases.Caps

/-! From level 21 on use the chord of sine, the rounding error
11/2, and an extra unit of population difference. In particular
the argument applies even at the unequal split at level 40. -/
namespace SphericalDesigns.Construction.Aliases
open Real Finset Arc Low SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open SphericalDesigns.Mask.Coefficients SphericalDesigns.Mask.Sample
noncomputable section
set_option maxHeartbeats 2000000

variable {L n j : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

lemma center_lower (g : Counts.Grid L n i) (jn : j < n) :
    15/4*((levelN n j:ℝ)+3/4) ≤ centerWeight L n j := by
  have lp : 0 < L := by have := g.large;omega
  let d := levelN n j
  have sm : 2*d+1 ≤ n := by dsimp [d,levelN];omega
  have dr : 2*(d:ℝ)+1 ≤ n := by exact_mod_cast sm
  have sp : 0 < Counts.step n := by unfold Counts.step; positivity
  let a := centerAt L (2*n+1) d
  have hd : d < n := by omega
  have p := g.positive
  have u : a/L ≤ π/2 := by
    rw [show a = centerAt L (2*n+1) d from rfl,Counts.center_angle lp]
    linarith only [Counts.step_identity n,mul_le_mul_of_nonneg_right dr sp.le]
  have v : 0 ≤ a/L := div_nonneg ((by norm_num : (0:ℝ)≤4).trans (g.center_clear hd).1) p.le
  have h : 635/1000 ≤ 2/π := (le_div_iff₀ pi_pos).mpr (by linarith only [pi_lt_d6])
  have q := (mul_le_mul_of_nonneg_right h v).trans (Real.mul_le_sin v u)
  have z : (L:ℝ)*(635/1000*(a/L)) = 635/1000*a := by field_simp
  have w : 5929/1000*((d:ℝ)+3/4) ≤ a := by
    unfold a;rw [Counts.center_eq]
    exact mul_le_mul_of_nonneg_right g.spacing.1 (by positivity)
  rw [Counts.level_weight lp jn]
  change 15/4*((d:ℝ)+3/4) ≤ L*sin (a/L)
  linarith only [w,z,mul_le_mul_of_nonneg_left q p.le,Nat.cast_nonneg (α:=ℝ) d]

lemma lower_count (g : Counts.Grid L n i) (jn : j < n) (l : 21 ≤ levelN n j) (e : Bool) :
    1482/1000 * centerWeight L n j - 13/4 ≤ (count L n i j e:ℝ) := by
  have h := g.mesh_product.1
  have sn := (mass_sinc (by exact_mod_cast g.large : 950 ≤ (L:ℝ)) h.le
    (g.spacing.2.trans (by norm_num))).1
  have a : 2964/1000 ≤ 2*L*sin (mesh L (2*n+1)/(4*L)) := by linarith only [sn,g.spacing.1]
  have p : 0 ≤ centerWeight L n j := by linarith only [center_lower g jn, Nat.cast_nonneg (α:=ℝ) (levelN n j)]
  have w : 2964/1000 * centerWeight L n j ≤ nominalMass L n j :=
    mul_le_mul_of_nonneg_right a p
  have lo := (abs_le.mp (g.delta_error l)).1
  rw [←g.mass_real jn,←Counts.split_sum,Nat.cast_add] at lo
  obtain ⟨_,r,t,_⟩ := (g.sizes jn).2 (by omega)
  have t' : (Counts.q L n i j:ℝ) ≤ Counts.p L n i j + 1 := by exact_mod_cast t
  have r' : (Counts.p L n i j:ℝ) ≤ Counts.q L n i j := by exact_mod_cast r
  unfold count
  split <;> linarith only [w,lo,t',r']

lemma away (g : Counts.Grid L n i) (B : Counts.InCells i n X Y) (jn : j < n)
    (l : 21 ≤ levelN n j) (e : Bool) :
    least (levelN n j) ≤ count L n i j e ∧
      cone L (levelN n j) (count L n i j e) (θ L n i X Y j e) := by
  have d : (21:ℝ) ≤ levelN n j := by exact_mod_cast l
  have a := center_lower g jn
  have k := lower_count g jn l e
  constructor
  · have c : 5*((levelN n j:ℝ)+1) ≤ count L n i j e := by linarith only [d,a,k]
    rw [least,if_neg (by omega),if_neg (by omega),if_neg (by omega),if_neg (by omega),if_neg (by omega)]
    exact_mod_cast c
  · have gap : |Counts.ordinate L n i X Y e j-centerAt L (2*n+1) j| ≤ 9/10 := by
      cases e
      · exact ((g.sites B).gaps j jn).2
      · exact ((g.sites B).gaps j jn).1
    have delta := (abs_le.mp ((true_angle g.positive _ _).trans gap)).2
    have y := g.angle B jn e
    rw [cone,slope,if_neg (by omega),if_neg (by omega),start,if_neg (by omega),θ,
      abs_of_nonneg (sin_nonneg_of_nonneg_of_le_pi y.1 y.2)]
    unfold centerWeight wScale at a k
    linarith only [a,k,d,delta]

theorem envelope (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (U : UniformCells i n X Y) (jn : j < n) (e : Bool) (p : count L n i j e ≠ 0) :
    least (levelN n j) ≤ count L n i j e ∧
      cone L (levelN n j) (count L n i j e) (θ L n i X Y j e) := by
  by_cases h : levelN n j < 21
  · obtain ⟨s,hj⟩ := from_level jn
    have k := poles g hi big U h s e (by rwa [←hj])
    rwa [←hj] at k
  · exact away g (U.inCells hi) jn (le_of_not_gt h) e

end
end SphericalDesigns.Construction.Aliases

