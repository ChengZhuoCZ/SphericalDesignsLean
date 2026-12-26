import SphericalDesigns.WindTail.Binomial
import SphericalDesigns.WindTail.Contour
namespace SphericalDesigns.Mask.Tail
open Real Finset
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 40000
/-- For all m≥310, the medium/far split is uniform. No estimate replaces
cosh(v) by exp(v)/2 near v=0. -/
lemma uniform_ratio {m:ℕ}(hm:310≤m){c q z g:ℝ}(c1:1≤c)(q0:0≤q)(g0:0≤g)
 (decideRatio:(311/310:ℝ)^2*q≤1)(test:z^303≤g*c^618)(z0:0≤z):
 c^2*((m:ℝ)^2*(q/c^2)^m)*z^303 ≤ (310^2*q^310)*g:=by
 have cp:=zero_lt_one.trans_le c1
 have M:=descend q0 2 decideRatio m hm
 have K: c^2*c^618≤(c^2)^m:=by rw[←pow_add,←pow_mul];exact pow_le_pow_right₀ c1 (by omega)
 have R:=mul_le_mul_of_nonneg_left test (show 0≤c^2*((m:ℝ)^2*(q/c^2)^m) by positivity)
 calc
   _≤c^2*((m:ℝ)^2*(q/c^2)^m)*(g*c^618):=R
   _=(((m:ℝ)^2*q^m)*g)*(c^2*c^618)/(c^2)^m:=by rw[div_pow];ring
   _≤((m:ℝ)^2*q^m)*g:=by
    apply (div_le_iff₀ (pow_pos (sq_pos_of_pos cp) _)).2
    exact mul_le_mul_of_nonneg_left K (by positivity)
   _≤_:=mul_le_mul_of_nonneg_right M g0
theorem near_outer {m:ℕ}(hm:310≤m){c z:ℝ}(c1:1≤c)(z1:1≤z)(link:z+z⁻¹=2*c):
 3*(256/25)*400000*(c^2*((m:ℝ)^2*((331/500)/c^2)^m)*z^303) < 1/10^8:=by
 have p:=profile_gain 618 461 (by decide) (by decide) z1 link
 have g:0≤gain 618 461:=by unfold gain;positivity
 have r:=uniform_ratio hm c1 (by norm_num:0≤(331/500:ℝ)) g (by norm_num) p (zero_le_one.trans z1)
 have h:=mul_le_mul_of_nonneg_left r (show (0:ℝ)≤3*(256/25)*400000 by norm_num)
 exact h.trans_lt (by linarith only[integer_gain_near])
theorem far_outer {m:ℕ}(hm:310≤m){c z:ℝ}(ch:3/2≤c)(z1:1≤z)(link:z+z⁻¹=2*c):
 3*(256/25)*400000*(c^2*((m:ℝ)^2*((361/500)/c^2)^m)*z^303) < 1/10^8:=by
 have c1:1≤c:=by linarith
 have cp:0<c:=by linarith
 have p:=profile_gain 410 357 (by decide) (by decide) z1 link
 have g:0≤gain 410 357:=by unfold gain;positivity
 let h:=gain 410 357*(2/3:ℝ)^208
 have ex:1≤((2/3:ℝ)*c)^208:=one_le_pow₀ (show (1:ℝ)≤(2/3)*c by linarith)
 have bound:z^303≤h*c^618:=by
   apply p.trans
   have a:=mul_le_mul_of_nonneg_left ex (mul_nonneg g (pow_nonneg cp.le 410))
   dsimp[h];rw[mul_pow] at a
   rw[show c^618=c^410*c^208 by rw[←pow_add]]
   linarith only[a]
 have r:=uniform_ratio hm c1 (by norm_num:0≤(361/500:ℝ)) (show 0≤h by dsimp[h];positivity)
    (by norm_num) bound (zero_le_one.trans z1)
 have t:=mul_le_mul_of_nonneg_left r (show (0:ℝ)≤3*(256/25)*400000 by norm_num)
 dsimp[h] at t
 exact t.trans_lt (by linarith only[integer_gain_far])
#print axioms near_outer
#print axioms far_outer
end
end SphericalDesigns.Mask.Tail
