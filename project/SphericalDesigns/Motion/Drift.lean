import SphericalDesigns.Motion.Joint
import SphericalDesigns.Mass954.JointMotion

/-! Pointwise meridian drift with the level-dependent constants on
page 14. The comparison uses a lower bound for sine on the arc. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar
open Latitude.PhysicalMass954
noncomputable section
set_option maxHeartbeats 1800000

def radius (d : ℕ) : ℝ := if d = 0 then 4 else if d = 1 then 9 else if d = 2 then 15 else 21
def κ (d : ℕ) : ℝ :=
  if d = 0 then 13/100 else if d = 1 then 6/100 else if d = 2 then 4/100 else 25/1000

lemma profile (d : ℕ) :
    0 < radius d ∧ radius d ≤ 21 ∧ 0 < κ d ∧ κ d ≤ 13/100 ∧ 51/100 ≤ 99/100*radius d*κ d := by
  unfold radius κ
  split_ifs <;> norm_num

theorem arc_error {L θ a R d k : ℝ} (hL : 950 ≤ L) (hp : 0 ≤ R) (hr : R ≤ 85/1000)
    (ha : |a| ≤ 1) (d0 : 0 < d) (du : d ≤ 21) (kk : 51/100 ≤ 99/100*d*k)
    (lo : d+85/1000 ≤ L*θ) (hi : d+85/1000 ≤ L*(π-θ)) :
    |L*(movedθ θ a (R/L)-θ)-a*R| ≤ k*R^2 ∧ |L*(movedθ θ a (R/L)-θ)| ≤ R := by
  have Lp : 0 < L := by linarith
  let r := R/L
  let η := d/L
  have rp : 0 ≤ r := div_nonneg hp Lp.le
  have ru : r ≤ 1/1000 := (div_le_iff₀ Lp).mpr (by linarith)
  have ep : 0 ≤ η := div_nonneg d0.le Lp.le
  have e1 : η ≤ 1/10 := (div_le_iff₀ Lp).mpr (by linarith)
  have re : r*L = R := div_mul_cancel₀ _ Lp.ne'
  have en : η*L = d := div_mul_cancel₀ _ Lp.ne'
  have p1 : η ≤ θ-r := (mul_le_mul_iff_left₀ Lp).mp (by nlinarith only [re,en,lo,hr])
  have p2 : θ+r ≤ π-η := (mul_le_mul_iff_left₀ Lp).mp (by nlinarith only [re,en,hi,hr])
  have lower : r ≤ θ := by linarith
  have upper : θ+r ≤ π := by linarith
  have co := enclosed_θ ha rp lower upper
  constructor
  · have sq := true_moved_cos ha rp lower upper
    have move : |a*r| ≤ r := by rw [abs_mul,abs_of_nonneg rp];simpa using mul_le_mul_of_nonneg_right ha rp
    have ⟨ml,mu⟩ := abs_le.mp move
    have t := cos_inverse_lip ep (p1.trans co.1) (co.2.trans p2)
      (show η ≤ θ+a*r by linarith) (show θ+a*r ≤ π-η by linarith)
    rw [sq] at t
    have z := t.trans (Z_linear_error ha rp (by linarith))
    have e2 := pow_le_pow_left₀ ep e1 2
    have es : 99/100*d ≤ L*sin η := by
      have v := Transition.Geom.sin_after_cubic ep
      have u : 99/100*η ≤ sin η := by nlinarith only [v,mul_le_mul_of_nonneg_left e2 ep,ep]
      nlinarith only [mul_le_mul_of_nonneg_left u Lp.le,en]
    let x := movedθ θ a r - (θ+a*r)
    have e : 99/100*d*|x| ≤ L*(51/100*r^2) := by
      have w : r^2/2+r^3/3 ≤ 51/100*r^2 := by
        nlinarith only [mul_le_mul_of_nonneg_left ru (sq_nonneg r),sq_nonneg r]
      exact (mul_le_mul_of_nonneg_right es (abs_nonneg x)).trans (by
        rw [mul_assoc];exact mul_le_mul_of_nonneg_left (z.trans w) Lp.le)
    have eq : L*(movedθ θ a r-θ)-a*R = L*x := by
      dsimp only [x];nlinarith only [congrArg (fun t : ℝ => a*t) re]
    change |L*(movedθ θ a r-θ)-a*R| ≤ _
    rw [eq,abs_mul,abs_of_pos Lp]
    apply (mul_le_mul_iff_right₀ (by positivity : 0 < 99/100*d)).mp
    have v : R^2 = r^2*L^2 := by rw [←re];ring
    rw [v]
    nlinarith only [mul_le_mul_of_nonneg_left e Lp.le,
      mul_le_mul_of_nonneg_right kk (mul_nonneg (sq_nonneg r) (sq_nonneg L))]
  · rw [abs_mul,abs_of_pos Lp,mul_comm L,←le_div_iff₀ Lp]
    exact abs_le.mpr ⟨by linarith only [co.1],by linarith only [co.2]⟩

theorem after_error (d : ℕ) {L θ u v : ℝ} (hL : 950 ≤ L) (small : √(u^2+v^2) ≤ 85/1000)
    (l : radius d+85/1000 ≤ L*θ) (h : radius d+85/1000 ≤ L*(π-θ)) :
    |L*(latitudeAfter L θ u v-θ)-u| ≤ κ d*(u^2+v^2) ∧
    |L*(latitudeAfter L θ u v-θ)| ≤ √(u^2+v^2) := by
  let R := √(u^2+v^2)
  have r2 : R^2 = u^2+v^2 := Real.sq_sqrt (by positivity)
  have rp : 0 ≤ R := Real.sqrt_nonneg _
  have lp : 0 < L := by linarith
  have p := profile d
  have comp : |u| ≤ R := by
    apply (sq_le_sq₀ (abs_nonneg _) rp).mp
    rw [sq_abs,r2];exact le_add_of_nonneg_right (sq_nonneg _)
  by_cases zero : R = 0
  · have ui : u = 0 := abs_nonpos_iff.mp (comp.trans_eq zero)
    have lo : 0 ≤ θ := nonneg_of_mul_nonneg_right (by linarith only [p.1,l]) lp
    have hi : θ ≤ π := sub_nonneg.mp (nonneg_of_mul_nonneg_right (by linarith only [p.1,h]) lp)
    change |L*(Real.arccos (cos θ*cos (R/L) - (u/L)*sin θ*Real.sinc (R/L))-θ)-u| ≤ _ ∧
      |L*(Real.arccos (cos θ*cos (R/L) - (u/L)*sin θ*Real.sinc (R/L))-θ)| ≤ R
    rw [←r2,zero,ui]
    simp [arccos_cos lo hi]
  have a : |u/R| ≤ 1 := by
    have q : 0 < R := lt_of_le_of_ne rp (Ne.symm zero)
    rw [abs_div,abs_of_pos q,div_le_one q];exact comp
  have e : latitudeAfter L θ u v = movedθ θ (u/R) (R/L) := by
    change Real.arccos (cos θ*cos (R/L) - (u/L)*sin θ*Real.sinc (R/L)) = _
    unfold movedθ movedZ
    rw [Real.sinc_of_ne_zero (div_ne_zero zero lp.ne')]
    congr 1
    field_simp
  rw [e,←r2,Real.sqrt_sq rp]
  have ans := arc_error hL rp small a p.1 p.2.1 p.2.2.2.2 l h
  rw [div_mul_cancel₀ _ zero] at ans
  exact ans

end
end SphericalDesigns.Construction.Motion

