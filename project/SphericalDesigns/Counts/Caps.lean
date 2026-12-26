import SphericalDesigns.Counts.Nominal

/-! An analytic enclosure of the two end discrepancies including the
effect of the grid ratio on the prescribed integers. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Mask.Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1300000

def capError (u : ℝ) : ℝ :=
  (5941/1000)^2/200000*u + (5941/1000)^4/(12*950^2)*u^3

lemma weight_expansion {L h u : ℝ} (l : 950 ≤ L) (hp : 0 ≤ h) (hu : h ≤ 5941/1000)
    (up : 0 ≤ u) (yp : 0 ≤ L*sin (h*u/L)) :
    let m := 2*L*sin (h/(4*L)) * (L*sin (h*u/L))
    0 ≤ h^2/2*u-m ∧ h^2/2*u-m ≤ capError u := by
  let y := h*u
  let v := L*sin (y/L)
  let a := 2*L*sin (h/(4*L))
  have lp : 0 < L := by linarith
  have ys : 0 ≤ y/L := by unfold y; positivity
  have yv : v ≤ y := (mul_le_mul_of_nonneg_left (sin_le ys) lp.le).trans_eq (mul_div_cancel₀ _ lp.ne')
  have vx : y-v ≤ y^3/(6*L^2) := by
    have k := mul_le_mul_of_nonneg_left (Transition.Geom.sin_after_cubic ys) lp.le
    have e : L*(y/L-(y/L)^3/6) = y-y^3/(6*L^2) := by field_simp
    rw [e] at k
    change y-y^3/(6*L^2) ≤ v at k
    linarith only [k]
  have mass := mass_sinc l hp (by linarith only [hu])
  change 99999/100000*(h/2) ≤ a ∧ a ≤ h/2 at mass
  have nonneg : 0 ≤ v := yp
  have val : h^2/2*u-a*v = (h/2-a)*v + h/2*(y-v) := by unfold y; ring
  change 0 ≤ h^2/2*u-a*v ∧ h^2/2*u-a*v ≤ capError u
  rw [val]
  constructor
  · exact add_nonneg (mul_nonneg (sub_nonneg.mpr mass.2) nonneg)
      (mul_nonneg (by positivity) (sub_nonneg.mpr yv))
  apply add_le_add
  · calc
      _ ≤ h/200000*y := mul_le_mul (by linarith only [mass.1]) yv nonneg (by positivity)
      _ = h^2/200000*u := by unfold y; ring
      _ ≤ _ := by gcongr
  · calc
      _ ≤ h/2*(y^3/(6*L^2)) := mul_le_mul_of_nonneg_left vx (by positivity)
      _ = h^4/(12*L^2)*u^3 := by unfold y; ring
      _ ≤ _ := by gcongr

lemma sum_linear : (∑ j ∈ range 21, ((j:ℝ)+3/4)) = 903/4 := by
  norm_num [sum_range_succ]

lemma sum_cube : (∑ j ∈ range 21, ((j:ℝ)+3/4)^3) = 3258927/64 := by
  norm_num [sum_range_succ]

lemma sum_error : (∑ j ∈ range 21, capError ((j:ℝ)+3/4)) < 59/10 := by
  simp only [capError,sum_add_distrib,← mul_sum,sum_cube]
  norm_num

variable {L n : ℕ} {i : Fin 26}

/-- The full sum is bounded before taking differences of consecutive
rounded prefixes. This prevents accumulation of 21 rounding errors. -/
theorem Grid.first_error (g : Grid L n i) :
    |(capTotal i:ℝ) - idealPrefix L n 21| < 9/2 := by
  have l := g.large
  have len := g.length
  have lp : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
  let h := mesh L (2*n+1)
  let f := fun j : ℕ => h^2/2*((j:ℝ)+3/4) - nominalMass L n j
  have each (j : ℕ) (hj : j ∈ range 21) : 0 ≤ f j ∧ f j ≤ capError ((j:ℝ)+3/4) := by
    have jn := mem_range.mp hj
    have pos := ((physical_centers (n:=n) lp j (by omega)).2.1.mpr (by omega)).le
    rw [center_eq,wScale] at pos
    dsimp only [f,nominalMass,centerWeight,wScale]
    rw [center_eq]
    exact weight_expansion (by exact_mod_cast l) g.mesh_product.1.le g.spacing.2 (by positivity) pos
  have non := sum_nonneg (s:=range 21) (f:=f) (fun j h => (each j h).1)
  have upp := (sum_le_sum (s:=range 21) (f:=f) (fun j h => (each j h).2)).trans_lt sum_error
  have form : ∑ j ∈ range 21, f j = 903/8*h^2 - idealPrefix L n 21 := by
    simp only [f,sum_sub_distrib,← mul_sum,sum_linear,idealPrefix]
    ring
  rw [form] at non upp
  have lead : (capTotal i:ℝ)+7/5 ≤ 903/8*h^2 ∧ 903/8*h^2 ≤ (capTotal i:ℝ)+4 := g.leading
  exact abs_lt.mpr ⟨by linarith only [non,lead.2],by linarith only [upp,lead.1]⟩

end
end SphericalDesigns.Construction.Counts
