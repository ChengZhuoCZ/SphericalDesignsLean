import SphericalDesigns.WindTail.Constants
namespace SphericalDesigns.Mask.Tail
open Real
noncomputable section
lemma exact_contour (m:ℕ){r u:ℝ}(rp:0<r):
 exp (2*(log r-m*(log r-sinh (log r)/u))) =
 r^2*(exp ((r-1/r)/u)/r^2)^m:=by
 have wr:2*sinh (log r)=r-1/r:=by rw[sinh_eq,exp_log rp,exp_neg,exp_log rp];ring
 let H:= (r-1/r)/u
 have sub:2*(log r-(m:ℝ)*(log r-sinh (log r)/u))=
  (log r+log r)+(m:ℝ)*(H-(log r+log r)):=by
   dsimp[H];rw[←wr];ring
 rw[sub,exp_add,exp_nat_mul,exp_sub,exp_add,exp_log rp,sq]
/-- A cap for a scaled squared amplitude E satisfying the physical ellipse
estimate.  The sharp m^2 prefactor and the critical 1.148 displacement are retained. -/
theorem near_cap{m:ℕ}(hm:310≤m){E D:ℝ}(d0:0≤D)
 (h:E≤3*D*exp (2*(log (171/100)-(m:ℝ)*(log (171/100)-sinh (log (171/100))/(287/250))))):
 (m:ℝ)^2*E ≤ (27/10^8)*D:=by
 rw[exact_contour m (by norm_num:0<(171/100:ℝ))] at h
 have h1:=pow_le_pow_left₀ (show 0≤exp (((171/100:ℝ)-1/(171/100))/(287/250))/(171/100)^2 by positivity) rate_near m
 have h2:=mul_le_mul_of_nonneg_left h1 (show 0≤(171/100:ℝ)^2 by positivity)
 have h3:=mul_le_mul_of_nonneg_left h2 (show 0≤3*D by positivity)
 have h4:=mul_le_mul_of_nonneg_left (h.trans h3) (sq_nonneg (m:ℝ))
 have h5:=mul_le_mul_of_nonneg_right (cap_near hm).le d0
 linarith only[h4,h5]
theorem far_cap{m:ℕ}(hm:310≤m){E D:ℝ}(d0:0≤D)
 (h:E≤3*D*exp (2*(log (46/25)-(m:ℝ)*(log (46/25)-sinh (log (46/25))/(119/100))))):
 (m:ℝ)^4*E ≤ (3/10^7)*D:=by
 rw[exact_contour m (by norm_num:0<(46/25:ℝ))] at h
 have h1:=pow_le_pow_left₀ (show 0≤exp (((46/25:ℝ)-1/(46/25))/(119/100))/(46/25)^2 by positivity) rate_far m
 have h2:=mul_le_mul_of_nonneg_left h1 (show 0≤(46/25:ℝ)^2 by positivity)
 have h3:=mul_le_mul_of_nonneg_left h2 (show 0≤3*D by positivity)
 have h4:=mul_le_mul_of_nonneg_left (h.trans h3) (pow_nonneg (Nat.cast_nonneg (α:=ℝ) m) 4)
 have h5:=mul_le_mul_of_nonneg_right (cap_far hm).le d0
 linarith only[h4,h5]
theorem trans_cap{m:ℕ}(hm:310≤m){E D:ℝ}(d0:0≤D)
 (h:E≤3*D*exp (2*(log (93/50)-(m:ℝ)*(log (93/50)-sinh (log (93/50))/(6/5))))):
 (m:ℝ)^2*E ≤ (19/10^14)*D:=by
 rw[exact_contour m (by norm_num:0<(93/50:ℝ))] at h
 have h1:=pow_le_pow_left₀ (show 0≤exp (((93/50:ℝ)-1/(93/50))/(6/5))/(93/50)^2 by positivity) rate_trans m
 have h2:=mul_le_mul_of_nonneg_left h1 (show 0≤(93/50:ℝ)^2 by positivity)
 have h3:=mul_le_mul_of_nonneg_left h2 (show 0≤3*D by positivity)
 have h4:=mul_le_mul_of_nonneg_left (h.trans h3) (sq_nonneg (m:ℝ))
 have h5:=mul_le_mul_of_nonneg_right (cap_trans hm).le d0
 linarith only[h4,h5]
#print axioms near_cap
end
end SphericalDesigns.Mask.Tail
