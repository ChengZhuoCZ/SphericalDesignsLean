import SphericalDesigns.Counts.Ordinates
import SphericalDesigns.PhaseSeparation

/-! Separation estimates in scaled coordinates. These allow the full
displacement 0.9 when bounding the number of vertices per polygon. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open SphericalDesigns.Mask.Coefficients SphericalDesigns.Mask.Sample
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 32768

variable {L n j k : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

lemma fixed_upper : ∀ i : Fin 26, ∀ d : Fin 21, fixed i d.val ≤ 20*(d.val+1) := by decide +kernel

lemma Grid.positive (g : Grid L n i) : 0 < (L:ℝ) := by
  have := g.large
  exact_mod_cast (show 0 < L by omega)

lemma Grid.center_clear (g : Grid L n i) (jn : j < n) :
    4 ≤ centerAt L (2*n+1) j ∧ centerAt L (2*n+1) j + 4 ≤ π*L := by
  have hl := g.spacing.1
  have h := g.mesh_product.1
  have u : (j:ℝ)+1 ≤ n := by exact_mod_cast jn
  have endp : ((n:ℝ)+1/2)*mesh L (2*n+1) = π*L := by
    unfold mesh Tperiod
    push_cast
    field_simp
  rw [center_eq]
  constructor
  · linarith only [hl,mul_nonneg h.le (Nat.cast_nonneg (α:=ℝ) j)]
  · linarith only [endp,hl,mul_le_mul_of_nonneg_left u h.le]

lemma Grid.angle (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (r : Bool) :
    ordinate L n i X Y r j / L ∈ Set.Icc 0 π := by
  obtain ⟨l,u⟩ := g.center_clear jn
  have gap : |ordinate L n i X Y r j-centerAt L (2*n+1) j| ≤ 9/10 := by
    cases r
    · exact (g.sites B).gaps j jn |>.2
    · exact (g.sites B).gaps j jn |>.1
  obtain ⟨a,b⟩ := abs_le.mp gap
  exact ⟨div_nonneg (by linarith only [a,l]) g.positive.le,
    (div_le_iff₀ g.positive).mpr (by linarith only [b,u])⟩

lemma Grid.small_radius (g : Grid L n i) (jn : j < n) (cap : levelN n j < 21) :
    (29/5)*((levelN n j:ℝ)+3/4) ≤ centerWeight L n j := by
  let d := levelN n j
  have du : (d:ℝ) ≤ 20 := by exact_mod_cast (show d ≤ 20 by omega)
  let y := centerAt L (2*n+1) d
  have lp := g.positive
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  have dlo : 5929/1000*((d:ℝ)+3/4) ≤ y := by
    rw [show y = _ from center_eq L n d]
    exact mul_le_mul_of_nonneg_right g.spacing.1 (by positivity)
  have dhi : y ≤ 130 := by
    rw [show y = _ from center_eq L n d]
    refine le_trans (mul_le_mul g.spacing.2 (add_le_add_right du _) (by positivity) (by norm_num)) ?_
    norm_num
  have lo : 0 ≤ y/L := div_nonneg (le_trans (by positivity) dlo) lp.le
  have hi : y/L ≤ 1/5 := (div_le_iff₀ lp).mpr (by linarith only [dhi,l])
  have bound : 99/100*(y/L) ≤ sin (y/L) := by
    have s := (sq_le_sq₀ lo (by norm_num : (0:ℝ) ≤ 1/5)).mpr hi
    linarith only [lo,Transition.Geom.sin_after_cubic lo,mul_le_mul_of_nonneg_right s lo]
  have e : (L:ℝ)*(99/100*(y/L)) = 99/100*y := by field_simp
  rw [level_weight (by exact_mod_cast lp : 0 < L) jn]
  change (29/5)*((d:ℝ)+3/4) ≤ (L:ℝ)*sin (y/L)
  linarith only [dlo,e,mul_le_mul_of_nonneg_left bound lp.le,Nat.cast_nonneg (α:=ℝ) d]

lemma Grid.count_margin (g : Grid L n i) (jn : j < n) :
    (q L n i j:ℝ)+4*(9/10) < 4*centerWeight L n j := by
  have qle : 2*q L n i j ≤ mass L n i j + 1 ∨ (q L n i j = 13 ∧ levelN n j = 0) := by
    by_cases h : levelN n j = 0
    · exact .inr ⟨((g.sizes jn).1 h).1,h⟩
    · left
      unfold q
      rw [if_neg h]
      omega
  by_cases cap : levelN n j < 21
  · have x := g.small_radius jn cap
    rcases qle with le | ⟨q0,d0⟩
    · have M : mass L n i j ≤ 20*(levelN n j+1) := by
        rw [g.mass_fixed jn cap]
        exact fixed_upper i ⟨_,cap⟩
      have Q : 2*(q L n i j:ℝ) ≤ 20*((levelN n j:ℝ)+1)+1 := by
        exact_mod_cast le.trans (Nat.add_le_add_right M 1)
      linarith only [Q,x,Nat.cast_nonneg (α:=ℝ) (levelN n j)]
    · rw [q0]
      rw [d0] at x
      norm_num at x ⊢
      linarith only [x]
  · have int := le_of_not_gt cap
    have Q : 2*(q L n i j:ℝ) ≤ (mass L n i j:ℝ)+1 := by
      exact_mod_cast qle.resolve_right (by omega)
    have W := g.away_mass jn int
    have M := (abs_le.mp (g.delta_error int)).2
    rw [← g.mass_real jn] at M
    have wp : 0 < centerWeight L n j := (physical_centers g.positive j (by omega)).2.1.mpr jn
    have cmp : nominalMass L n j ≤ 3*centerWeight L n j := by
      apply mul_le_mul_of_nonneg_right _ wp.le
      have s := mass_sinc (by exact_mod_cast g.large : 950 ≤ (L:ℝ)) g.mesh_product.1.le
        (g.spacing.2.trans (by norm_num))
      linarith only [s.2,g.spacing.2]
    linarith only [Q,W,M,cmp]

lemma Grid.angle_margin (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (r : Bool) :
    (q L n i j:ℝ) < 4*L*sin (ordinate L n i X Y r j/L) := by
  have gap : |ordinate L n i X Y r j-centerAt L (2*n+1) j| ≤ 9/10 := by
    cases r
    · exact (g.sites B).gaps j jn |>.2
    · exact (g.sites B).gaps j jn |>.1
  have e := (abs_le.mp ((true_angle g.positive _ _).trans gap)).1
  have c := g.count_margin jn
  unfold centerWeight wScale at c
  linarith only [e,c]

end
end SphericalDesigns.Construction.Counts
