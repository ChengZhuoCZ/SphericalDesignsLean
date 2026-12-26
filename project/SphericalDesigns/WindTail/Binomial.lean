import SphericalDesigns.WindTail.Constants
import Mathlib.Data.Nat.Choose.Sum
namespace SphericalDesigns.Mask.Tail
open Real Finset
noncomputable section
set_option maxRecDepth 75000
set_option maxHeartbeats 750000
/-- Single binomial coefficient controls the *joint* endpoint loss of the
growing degree-150 window and the polar contour, also at the Chebyshev corner. -/
theorem choose_profile (n j d:ℕ)(jn:j≤n)(shift:d+(n-j)=j){z:ℝ}(zp:0<z):
 z^d*(n.choose j:ℝ)≤(z+z⁻¹)^n:=by
 rw[add_pow]
 have b:=single_le_sum (s:=range (n+1))
  (f:=fun k=>z^k*(z⁻¹)^(n-k)*(n.choose k:ℝ)) (fun _ _=>by positivity) (mem_range.mpr (Nat.lt_succ_of_le jn))
 have cancel:z^j*(z⁻¹)^(n-j)=z^d:=by
   nth_rw 1 [←shift]
   rw[pow_add,inv_pow,mul_assoc,mul_inv_cancel₀ (pow_ne_zero _ zp.ne'),mul_one]
 dsimp only at b
 rwa[cancel] at b
def gain (n j:ℕ):ℝ:=2^n/(n.choose j:ℝ)
theorem profile_gain(n j:ℕ)(valid:304+(n-j)=j)(ji:j≤n){z c:ℝ}(z1:1≤z)(scale:z+z⁻¹=2*c):
 z^303≤gain n j*c^n:=by
 have zp:0<z:=zero_lt_one.trans_le z1
 have bb:=choose_profile n j 304 ji valid zp
 rw[scale,mul_pow] at bb
 have den:0<(n.choose j:ℝ):=by exact_mod_cast Nat.choose_pos ji
 apply (pow_le_pow_right₀ z1 (show 303≤304 by decide)).trans
 unfold gain
 rw[div_mul_eq_mul_div]
 exact (le_div_iff₀ den).mpr bb
/-- Constants contain no floating-point step. The wider binomial chosen on
the second branch trades 208 powers of cosh for the uniform threshold 3/2. -/
lemma integer_gain_near:
  3*(256/25:ℝ)*400000*(310^2*(331/500:ℝ)^310)*gain 618 461 < 1/10^8:=by
 have q := (Rat.cast_lt (K:=ℝ)).2 (show
  3*(256/25:ℚ)*400000*(310^2*(331/500:ℚ)^310)*(2^618/(Nat.choose 618 461:ℚ)) < 1/10^8 by rw [Nat.choose_eq_factorial_div_factorial (by decide)]; decide +kernel)
 push_cast at q;exact q
lemma integer_gain_far:
  3*(256/25:ℝ)*400000*(310^2*(361/500:ℝ)^310)*gain 410 357*(2/3:ℝ)^208 < 1/10^8:=by
 have q := (Rat.cast_lt (K:=ℝ)).2 (show
  3*(256/25:ℚ)*400000*(310^2*(361/500:ℚ)^310)*(2^410/(Nat.choose 410 357:ℚ))*(2/3:ℚ)^208 < 1/10^8 by rw [Nat.choose_eq_factorial_div_factorial (by decide)]; decide +kernel)
 push_cast at q;exact q
#print axioms profile_gain
#print axioms integer_gain_near
end
end SphericalDesigns.Mask.Tail
