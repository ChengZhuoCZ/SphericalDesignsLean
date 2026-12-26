import SphericalDesigns.Enclosure.Doubling

/-! Real-variable Bessel table certification. All actual arguments
lie in [1,1830]. The value at the far end is estimated analytically. -/
namespace SphericalDesigns.Construction.Enclosure
open Real Bessel
noncomputable section
set_option maxHeartbeats 1600000

def toleranceJ := (1:ℝ)/10^88
def scaleJ := (10:ℝ)^96

lemma far_exp : (2719/1000:ℝ)^2280 / wt 2400 ≤ (1/10^100:ℝ)^2 := by
  have t : (2719/1000:ℚ)^2280 / (81/25:ℚ)^2400 ≤ (1/10^100:ℚ)^2 := by decide +kernel
  unfold wt
  have e := (Rat.cast_le (K:=ℝ)).mpr t
  push_cast at e;exact e

theorem far_J {x : ℝ} (p : 0 ≤ x) (u : x ≤ 1830) : |J 2400 x| ≤ 1/10^100 := by
  have z : rate*x ≤ (2280:ℕ) := by
    refine (mul_le_mul_of_nonneg_left u rate_pos.le).trans ?_
    norm_num [rate,B,Transition.inflation]
  rw [←sq_le_sq₀ (abs_nonneg _) (by norm_num : (0:ℝ) ≤ 1/10^100),sq_abs]
  refine le_trans ?_ ((mass_le 2400 x).trans ((exp_tail 2400 p).trans ?_))
  · exact le_mul_of_one_le_left (sq_nonneg _) (show 1 ≤ dim 2400 by norm_num [dim])
  · exact (div_le_div_of_nonneg_right ((exp_le_exp.mpr z).trans (exponential 2280))
      (wt_pos _).le).trans far_exp

structure NearJ (x : ℝ) (j : ℕ → ℝ) : Prop where
  lo : 1 ≤ x
  hi : x ≤ 1830
  seed0 : |B*x*j 0-sin (B*x)| ≤ 1/10^89
  seed1 : |B*x*j 1-j 0+cos (B*x)| ≤ 1/10^89
  last : j 2400 = 0
  step : ∀ k, k+2 ≤ 2400 →
    |B*x*(j k+j (k+2))-(2*(k:ℝ)+3)*j (k+1)| ≤ toleranceJ

def slope (x : ℝ) (k : ℕ) := (2*(k:ℝ)+3)/(B*x)

variable {x : ℝ} {j : ℕ → ℝ} {k : ℕ}

lemma NearJ.one (h : NearJ x j) : 1 ≤ B*x := one_le_mul_of_one_le_of_one_le
  (by norm_num [B,Transition.inflation]) h.lo

lemma divide_error {u v e : ℝ} (b : 1 ≤ v) (t : |v*u| ≤ e) : |u| ≤ e := by
  rw [abs_mul] at t
  exact le_trans (le_mul_of_one_le_left (abs_nonneg _) (b.trans (le_abs_self _))) t

theorem NearJ.defects (h : NearJ x j) :
    Errors 2400 (slope x) (fun i => j i-J i x) toleranceJ := by
  have vp : 0 < B*x := zero_lt_one.trans_le h.one
  have t : |j 0-J 0 x| ≤ 1/10^89 := by
    apply divide_error h.one
    rw [mul_sub,J0_mul]
    exact h.seed0
  have m : (1:ℝ)/10^89 ≤ toleranceJ := by norm_num [toleranceJ]
  constructor
  · norm_num [toleranceJ]
  · intro k;unfold slope;positivity
  · intro i k hik;unfold slope;gcongr
  · exact t.trans m
  · apply divide_error h.one
    rw [mul_sub,J1_mul,show B*x*j 1-(J 0 x-cos (B*x)) =
      (B*x*j 1-j 0+cos (B*x))+(j 0-J 0 x) by ring]
    exact (abs_add_le ..).trans ((add_le_add h.seed1 t).trans (by norm_num [toleranceJ]))
  · rw [h.last,zero_sub,abs_neg]
    exact (far_J (zero_le_one.trans h.lo) h.hi).trans (by norm_num [toleranceJ])
  · intro k u
    apply divide_error h.one
    convert h.step k u using 2
    rw [slope]
    have v := J_step k x
    rw [mul_sub (B*x),←mul_assoc (B*x) (_ / _),mul_div_cancel₀ _ vp.ne']
    linarith only [v]

theorem NearJ.bound (h : NearJ x j) (u : k ≤ 2400) :
    |j k-J k x| ≤ 1/10^80 :=
  (h.defects.bound u).trans (by norm_num [toleranceJ])

end
end SphericalDesigns.Construction.Enclosure

