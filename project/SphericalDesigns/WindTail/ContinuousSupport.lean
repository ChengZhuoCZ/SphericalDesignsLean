import SphericalDesigns.WindTail.CapCost
namespace SphericalDesigns.Mask.Tail
open Real Set Finset MeasureTheory Coefficients
open scoped Interval
noncomputable section
set_option maxHeartbeats 900000
/-- A supported perturbation on the two actual pole caps. No formal use
of a possibly reversed central interval or of an arbitrary quadrature. -/
theorem cap_integral_le {L m K:ℝ}(lp:0<L)(mp:0<m)(lm:m≤L)(kp:0≤K)
 (g:ℝ→ℝ)(cg:Continuous g)
 (edge:∀y∈Icc 0 (π*L),g y≤m*K/(144/125))
 (off:∀y∈Icc 0 (π*L),m/(144/125)< |wScale L y|→g y≤0):
 (∫y in (0:ℝ)..π*L,g y)≤4*m^2*K:=by
 let a:=π*m/(2*(144/125))
 let T:=π*L
 have a0:0≤a:=by dsimp[a];positivity
 have a1:a≤T-a:=by
   have b:=mul_le_mul_of_nonneg_left lm pi_pos.le
   have u:=mul_nonneg pi_pos.le mp.le
   have eq:2*a=(125/144:ℝ)*(π*m):=by dsimp[a];ring
   have h:=mul_le_of_le_one_left u (show (125/144:ℝ)≤1 by norm_num)
   dsimp only[T];linarith only[eq,h,b]
 have upper(x z:ℝ)(hx:0≤x)(hz:z≤T)(xz:x≤z):
  (∫y in x..z,g y)≤(z-x)*(m*K/(144/125)):=by
   have H:=intervalIntegral.integral_mono_on (μ:=volume) xz (cg.intervalIntegrable ..)
    (continuous_const.intervalIntegrable ..) (fun y hy=>edge y ⟨hx.trans hy.1,hy.2.trans hz⟩)
   simpa only[intervalIntegral.integral_const,smul_eq_mul] using H
 have lo:=upper 0 a le_rfl (by linarith only[a1,a0]) a0
 have hi:=upper (T-a) T (by linarith only[a0,a1]) le_rfl (by linarith only[a0])
 have mid:(∫y in a..T-a,g y)≤0:=by
  have H:=intervalIntegral.integral_mono_on_of_le_Ioo (μ:=volume) a1 (cg.intervalIntegrable ..)
    (continuous_const.intervalIntegrable ..) (fun y hy=>by
      have ylo:0≤y:=a0.trans hy.1.le
      have yhi:y≤T:=by linarith only[hy.2,a0]
      apply off y ⟨ylo,yhi⟩
      by_contra! n
      have j:=cap_distance lp ylo yhi n
      have l:min y (T-y)>a:=lt_min hy.1 (by linarith only[hy.2])
      exact (not_le_of_gt l) j)
  simpa only[intervalIntegral.integral_zero] using H
 have add(x y z:ℝ): (∫u in x..y,g u)+(∫u in y..z,g u)=∫u in x..z,g u:=
   intervalIntegral.integral_add_adjacent_intervals (cg.intervalIntegrable ..) (cg.intervalIntegrable ..)
 have ineq:(∫y in (0:ℝ)..π*L,g y)≤ 2*a*(m*K/(144/125)):=by
  change (∫y in (0:ℝ)..T,g y)≤_
  linarith only[lo,hi,mid,add 0 a (T-a),add 0 (T-a) T]
 apply ineq.trans
 have z:=mul_le_mul_of_nonneg_right pi_lt_four.le (mul_nonneg (sq_nonneg m) kp)
 have p:=mul_nonneg (sq_nonneg m) kp
 have eq:2*a*(m*K/(144/125))=(125/144:ℝ)^2*(π*(m^2*K)):=by dsimp[a];ring
 rw[eq,mul_assoc (4:ℝ)]
 exact (mul_le_of_le_one_left (mul_nonneg pi_pos.le p) (by norm_num)).trans z
#print axioms cap_integral_le
end
end SphericalDesigns.Mask.Tail
