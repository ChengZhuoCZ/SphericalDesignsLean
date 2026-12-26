import SphericalDesigns.Low.Channels

/-! A direct frequency representation for a finite trigonometric profile
multiplied by sinc. The intervals of width 2d overlap twice, except for
the zero frequency. This section establishes the precise norm estimate
without an abstract Paley–Wiener extension. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset Set MeasureTheory MeridianFourier
noncomputable section
set_option maxHeartbeats 1100000

def γ (j : ℕ) : ℝ := if j = 0 then 2 else 1

lemma gamma_pos (j : ℕ) : 0 < γ j := by unfold γ; split <;> norm_num

def band (d : ℝ) (j : ℕ) (f : ℝ → ℝ) : ℝ :=
  ∫ z in ((j:ℝ)-1)*d..((j:ℝ)+1)*d, f z

def moment (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (f : ℝ → ℝ) : ℝ :=
  ∑ j ∈ range L, A j * (band d j f / (2*d))

variable {f g : ℝ → ℝ} {L : ℕ} {d : ℝ}

lemma band_zero (d : ℝ) (c : Continuous f) (even : ∀ x, f (-x) = f x) :
    band d 0 f / γ 0 = ∫ x in (0:ℝ)..d, f x := by
  have e := intervalIntegral.integral_comp_sub_left f (a:=0) (b:=d) 0
  simp only [zero_sub,even,neg_zero] at e
  unfold band γ
  simp only [Nat.cast_zero,zero_sub,neg_one_mul,zero_add,one_mul,ite_true]
  rw [←intervalIntegral.integral_add_adjacent_intervals (c.intervalIntegrable (-d) 0)
    (c.intervalIntegrable 0 d),←e]
  ring

lemma bands_sum (d : ℝ) (c : Continuous f) (even : ∀ x, f (-x) = f x) (n : ℕ) :
    ∑ j ∈ range (n+1), band d j f / γ j =
      (∫ z in (0:ℝ)..(n:ℝ)*d, f z) + ∫ z in (0:ℝ)..((n:ℝ)+1)*d, f z := by
  induction n with
  | zero => simp [band_zero d c even]
  | succ n ih =>
    rw [sum_range_succ,ih,γ,if_neg (Nat.succ_ne_zero n),div_one,band]
    simp only [Nat.cast_add,Nat.cast_one,add_sub_cancel_right]
    rw [add_comm (∫ z in (0:ℝ)..(n:ℝ)*d, f z),add_assoc,
      intervalIntegral.integral_add_adjacent_intervals (c.intervalIntegrable ..)
        (c.intervalIntegrable ..)]

lemma bands_le (lp : 0 < L) (dp : 0 < d) (size : (L:ℝ)*d ≤ 1)
    (c : Continuous f) (even : ∀ x, f (-x) = f x) (pos : ∀ x, 0 ≤ f x) :
    ∑ j ∈ range L, band d j f / γ j ≤ ∫ z in (-1:ℝ)..1, f z := by
  cases L with
  | zero => omega
  | succ n =>
    rw [bands_sum d c even]
    have q := band_zero 1 c even
    norm_num [band,γ] at q
    have up : ((n:ℝ)+1)*d ≤ 1 := by simpa using size
    have p : (n:ℝ)*d ≤ 1 := by linarith only [up,dp]
    have mono (x : ℝ) (a : 0 ≤ x) (b : x ≤ 1) :
        (∫ z in (0:ℝ)..x, f z) ≤ ∫ z in (0:ℝ)..1, f z :=
      intervalIntegral.integral_mono_interval le_rfl a b
        (Filter.Eventually.of_forall pos) (c.intervalIntegrable ..)
    linarith only [mono _ (by positivity) p,mono _ (by positivity) up,q]

lemma band_const (d : ℝ) (j : ℕ) (x : ℝ) : band d j (fun _ => x) = 2*d*x := by
  simp only [band,intervalIntegral.integral_const,smul_eq_mul]
  ring

lemma band_sq (dp : 0 < d) (c : Continuous f) (j : ℕ) :
    band d j f ^ 2 ≤ 2*d*band d j (fun z => f z ^ 2) := by
  let a := ((j:ℝ)-1)*d
  let b := ((j:ℝ)+1)*d
  let v := band d j f
  have ab : a ≤ b := by dsimp [a,b]; linarith only [dp]
  have p : 0 ≤ ∫ z in a..b, (2*d)^2*f z ^ 2 - 2*(2*d)*v*f z + v^2 := by
    apply intervalIntegral.integral_nonneg ab
    intro z _
    linarith only [sq_nonneg (2*d*f z-v)]
  rw [intervalIntegral.integral_add (((continuous_const.mul (c.pow 2)).sub
        (continuous_const.mul c)).intervalIntegrable ..) (continuous_const.intervalIntegrable ..),
      intervalIntegral.integral_sub ((continuous_const.mul (c.pow 2)).intervalIntegrable ..)
        ((continuous_const.mul c).intervalIntegrable ..),
      intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul] at p
  change 0 ≤ (2*d)^2 * band d j (fun z => f z^2) - 2*(2*d)*v*v +
    band d j (fun _ => v^2) at p
  rw [band_const] at p
  apply le_of_mul_le_mul_left _ dp
  change d * v^2 ≤ _
  linarith only [p]

lemma band_cast (b : Bool) (A : ℕ → ℝ) (zero : b = true → A 0 = 0) (j : ℕ) :
    γ j * A j ^ 2 = 2/π * (A j ^ 2*weight b j) := by
  have p := pi_pos
  by_cases e : j = 0
  · subst j
    cases b
    · simp [γ,weight]
      field_simp
    · simp [zero rfl,γ]
  · rw [γ,weight,if_neg e,if_neg e]
    field_simp

lemma norm_sum (lp : 0 < L) (b : Bool) (A : ℕ → ℝ) (zero : b = true → A 0 = 0) :
    ∑ j ∈ range L, γ j * A j ^ 2 =
      2/(π*L) * Low.allY L (fun y => profile b L L A y ^ 2) := by
  have l : 0 < (L:ℝ) := by exact_mod_cast lp
  simp_rw [band_cast b A zero]
  rw [←mul_sum,Low.allY,physical_energy b L L lp]
  field_simp

end
end SphericalDesigns.Construction.Bessel
