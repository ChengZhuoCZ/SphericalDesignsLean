import SphericalDesigns.EllipticHarmonic
import SphericalDesigns.EllipseBound
import SphericalDesigns.MeridionalNorm
namespace SphericalDesigns.Polar
open Real Finset
noncomputable section
/-- The ellipse can be any rational r; using arcosh to select the optimal
r is not needed for a rigorous rate. The ratio condition is on the actual
colatitude, not its nominal rounded center. -/
theorem cone_decay {n j L:ℕ}(hm:j<n+1)(hL:n+1≤L)(θ:ℝ){u r:ℝ}(up:0<u)(r1:1≤r)(ur:2≤u*r)
 (cone:u*L*|sin θ|≤(j+1:ℕ)):
 (actualWave (j+1) (n-j) (sin θ) (cos θ))^2 ≤
 (2*((n+1:ℕ):ℝ)+1)*
 ((((n+1:ℕ):ℝ)/L)*(exp ((r-1/r)/u)/r^2))^(j+1):=by
 let l:ℝ:=(n+1:ℕ);let m:ℝ:=(j+1:ℕ);let x:ℝ:=l/L;let a:=r/x
 have posL:0<(L:ℝ):=by exact_mod_cast (show 0<L by omega)
 have xp:0<x:=by dsimp[x,l];positivity
 have x1:x≤1:=by dsimp[x,l];apply (div_le_one posL).2;exact_mod_cast hL
 have rp:0<r:=zero_lt_one.trans_le r1
 have a1:1≤a:=(one_le_div xp).2 (x1.trans r1)
 have scale:l=(L:ℝ)*x:=by dsimp[x];field_simp
 have slot:l*(a-a⁻¹)=(L:ℝ)*(r-x^2/r):=by rw[scale];dsimp[a];field_simp [xp.ne',rp.ne'] <;> ring
 have num:0≤r-x^2/r:=by
  apply sub_nonneg_of_le;apply (div_le_iff₀ rp).2
  simpa only[pow_two] using pow_le_pow_left₀ xp.le (x1.trans r1) 2
 have ex:l*(2*width θ a)≤m*((r-x^2/r)/u):=by
  unfold width
  calc
   l*(2*(|sin θ| *(a-a⁻¹)/2)) = |sin θ| *(l*(a-a⁻¹)) := by ring
   _ = |sin θ| *((L:ℝ)*(r-x^2/r)) := by rw[slot]
   _ ≤ m*((r-x^2/r)/u) := by
    rw[←mul_div_assoc,le_div_iff₀ up]
    have hc:=mul_le_mul_of_nonneg_right cone num
    dsimp[m]
    nlinarith only[hc]
 have expbd:(exp (2*width θ a))^(n+1)≤(exp ((r-x^2/r)/u))^(j+1):=by
   rwa[←exp_nat_mul,←exp_nat_mul,exp_le_exp]
 have cf:0≤2*l+1:=by dsimp[l];positivity
 have cap:=(harmonic_ellipse hm θ a1).trans (mul_le_mul_of_nonneg_left expbd cf)
 let Q:=actualWave (j+1) (n-j) (sin θ) (cos θ)
 have den:0<a^2:=sq_pos_of_pos (zero_lt_one.trans_le a1)
 have quotient:Q^2≤(2*l+1)*(exp ((r-x^2/r)/u)/a^2)^(j+1):=by
   rw[div_pow,←mul_div_assoc];exact (le_div_iff₀ (pow_pos den _)).2 cap
 have quotient_eq:exp ((r-x^2/r)/u)/a^2=x^2*exp ((r-x^2/r)/u)/r^2:=by
   dsimp[a];field_simp [xp.ne',rp.ne'] <;> ring
 rw[quotient_eq] at quotient
 exact quotient.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
      (ellipse_fraction xp x1 up rp ur) _) cf)
#print axioms cone_decay
end
end SphericalDesigns.Polar
