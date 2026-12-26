import SphericalDesigns.Dense.Expansion
import SphericalDesigns.Bessel.Origin

/-! The moment constraints come from vanishing at the actual pole.
The constant coefficient may be discarded only in order zero. -/
namespace SphericalDesigns.Dense
open Finset Real SphericalDesigns.Polar
open SphericalDesigns.Construction.MeridianFourier (factor_vanish)
open SphericalDesigns.Construction.Bessel (polynomial_smooth)
noncomputable section
set_option maxHeartbeats 2100000
set_option maxRecDepth 8192

variable {d p m k j : ℕ} {v : Fin (k+1) → ℝ} {x : Vec}

def flipSign (p : ℕ) : ℝ := if p=0 then -1 else 1
lemma flipSign_sq (p : ℕ) : flipSign p*flipSign p = 1 := by unfold flipSign;split <;> norm_num

lemma waveF_smooth (p i : ℕ) : ContDiff ℝ ⊤ (fun θ => waveF p θ i) := by
  unfold waveF;split_ifs <;> fun_prop

lemma deriv_waveF (p i : ℕ) (θ : ℝ) :
    HasDerivAt (fun t => waveF p t i) (flipSign p * waveD p θ i) θ := by
  have h := (hasDerivAt_id' θ).const_mul (freq p i)
  by_cases e : p=0
  · convert h.cos using 1 <;> simp [waveF,waveV,waveD,flipSign,e] <;> ring
  · convert h.sin using 1 <;> simp [waveF,waveV,waveD,flipSign,e] <;> ring

lemma deriv_expand (d p : ℕ) (x : Vec) (θ : ℝ) :
    HasDerivAt (expand d p x) (flipSign p * dot d x (waveD p θ)) θ := by
  have h := HasDerivAt.fun_sum (u:=range d)
    (fun i _ => (deriv_waveF p i θ).const_mul (x i))
  convert h using 1
  rw [dot,mul_sum];apply sum_congr rfl;intro i _;ring

lemma jet_one (i : ℕ) (x : Vec) (e : j%2=p) :
    iteratedDeriv j (fun θ => x i*waveF p θ i) 0 =
      (-1:ℝ)^(j/2) * (x i * freq p i ^ j) := by
  rw [iteratedDeriv_const_mul ((waveF_smooth p i).of_le le_top).contDiffAt]
  unfold waveF
  rcases show p=0 ∨ p=1 by omega with rfl|rfl
  · simp only [if_true,iteratedDeriv_comp_const_mul contDiff_cos, mul_zero]
    rw [show j = 2*(j/2) by omega,iteratedDeriv_even_cos]
    simp only [Pi.mul_apply,Pi.pow_apply,Pi.neg_apply,Pi.one_apply,cos_zero,mul_one,
      Nat.mul_div_cancel_left _ (by decide : 0<2)]
    ring
  · simp only [if_neg (by decide : ¬1=0),iteratedDeriv_comp_const_mul contDiff_sin,mul_zero]
    have h := iteratedDeriv_odd_sin (j/2)
    rw [show 2*(j/2)+1 = j by omega] at h
    rw [h];simp;ring

lemma expand_smooth (d p : ℕ) (x : Vec) : ContDiff ℝ ⊤ (expand d p x) := by
  unfold expand dot
  apply ContDiff.sum;intro i _
  exact contDiff_const.mul (waveF_smooth ..)

lemma jet_zero (d : ℕ) (x : Vec) (e : j%2=p) :
    iteratedDeriv j (expand d p x) 0 =
      (-1:ℝ)^(j/2) * ∑ i ∈ range d, x i * freq p i ^ j := by
  induction d with
  | zero =>
    have z : expand 0 p x = 0 := by ext; simp [expand,dot]
    have t (i : ℕ) : iteratedDeriv i (0:ℝ→ℝ)=0 := by
      induction i with
      | zero => rfl
      | succ i ih => rw [iteratedDeriv_succ,ih];ext;simp
    simp [z,t]
  | succ d ih =>
    have a : expand (d+1) p x = expand d p x + (fun θ => x d * waveF p θ d) := by
      ext;simp [expand,dot,sum_range_succ]
    rw [a,iteratedDeriv_add ((expand_smooth d p x).of_le le_top).contDiffAt
      ((contDiff_const.mul (waveF_smooth p d)).of_le le_top).contDiffAt,ih,jet_one d x e,sum_range_succ,mul_add]

lemma channel_origin (r : j < m) (v : Fin (k+1) → ℝ) :
    iteratedDeriv j (channel m k v) 0 = 0 := by
  have c : ContDiff ℝ ⊤ (fun θ => (channelPoly m k v).eval (cos θ)) :=
    (polynomial_smooth _).comp contDiff_cos
  rw [show channel m k v = fun θ => (sin θ)^m*(channelPoly m k v).eval (cos θ)
    from funext (channel_poly m k v)]
  exact factor_vanish j m contDiff_sin c 0 sin_zero r

theorem moments_of_expand (e : expand d p x = channel m k v) : Difference.Moments d p m x := by
  intro j h r
  have k := jet_zero d x r
  rw [e,channel_origin h] at k
  exact (mul_eq_zero.mp k.symm).resolve_left (by simp)

end
end SphericalDesigns.Dense
