import SphericalDesigns.EllipticHarmonic
import SpinShell.North
namespace SphericalDesigns.Mask.Tail
open Real SphericalDesigns.Polar SphereCert.SpinShell
noncomputable section
set_option maxHeartbeats 1000000
/-- One contour controls an adjacent order as well as the original order;
power loss exp(v) is incurred once, including the m−1 boundary. -/
theorem three_orders {n j L m:ℕ}(jl:j<n+1)(ll:n+1≤L)(jm:m≤j+2)(θ:ℝ){u v:ℝ}
 (up:0<u)(vp:0≤v)(cone:u*L*|sin θ|≤m):
 (actualWave (j+1) (n-j) (sin θ) (cos θ))^2 ≤
 (2*((n+1:ℕ):ℝ)+1)*exp (2*(v-m*(v-sinh v/u))):=by
 let W:=actualWave (j+1) (n-j) (sin θ) (cos θ)
 have a:1≤exp v:=one_le_exp_iff.mpr vp
 have h:=harmonic_ellipse jl θ a
 have width_eq:width θ (exp v)=|sin θ| *sinh v:=by
  rw[width,sinh_eq,exp_neg];ring
 rw[width_eq,←exp_nat_mul,←exp_nat_mul,←exp_nat_mul] at h
 change W^2 * exp _ ≤ _ at h
 have cr:0≤sinh v:=sinh_nonneg_iff.mpr vp
 have jl':(n+1:ℕ)≤(L:ℝ):=by exact_mod_cast ll
 have ml:(m:ℝ)≤((j+1:ℕ):ℝ)+1:=by exact_mod_cast jm
 have l1:=mul_le_mul_of_nonneg_right jl' (abs_nonneg (sin θ))
 have l2:(n+1:ℕ)*|sin θ|≤(m:ℝ)/u:=by
  apply (le_div_iff₀ up).2
  nlinarith only[mul_le_mul_of_nonneg_right l1 up.le,cone]
 have e: ((n+1:ℕ):ℝ)*(2*(|sin θ| *sinh v))-((j+1:ℕ):ℝ)*(2*v)≤2*(v-m*(v-sinh v/u)):=by
  have f:=mul_le_mul_of_nonneg_right l2 cr
  have g:=mul_le_mul_of_nonneg_right ml vp
  simp only [div_eq_mul_inv] at f ⊢
  nlinarith only [f,g]
 have r:=mul_le_mul_of_nonneg_right h (show 0≤exp (-((j+1:ℕ):ℝ)*(2*v)) by positivity)
 simp only[Nat.cast_ofNat,mul_assoc,←exp_add] at r
 have y:((j+1:ℕ):ℝ)*(2*v)+ -((j+1:ℕ):ℝ)*(2*v)=0:=by ring
 rw[y,exp_zero,mul_one] at r
 refine r.trans (mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (by positivity))
 linarith only[e]
#print axioms three_orders
end
end SphericalDesigns.Mask.Tail
