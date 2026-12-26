import SphericalDesigns.WindTail.WeightedOuter
import SphericalDesigns.WindTail.TrueCap
namespace SphericalDesigns.Mask.Tail
open Real Finset
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 20000
lemma twice_exp_fixed {x a b:ℝ} (h:0≤x)(h':x≤1)
 (n:(∑ i∈range 10,x^i/(i.factorial:ℝ))+x^10*((10:ℝ)+1)/(Nat.factorial 10*10)≤a)
 (a2:a^2≤b):exp (2*x)≤b:=by
 have H:exp x≤a:=(exp_bound' (n:=10) h h' (by decide)).trans n
 rw[two_mul,exp_add,←sq]
 exact ((sq_le_sq₀ (exp_pos x).le ((exp_pos x).le.trans H)).2 H).trans a2
lemma exp_zero_branch:exp ((551:ℝ)/288) ≤ (331/500)*(256/25):=by
 have h:=twice_exp_fixed (x:=(551:ℝ)/576) (a:=26033/10000) (b:=331/500*(256/25))
   (by norm_num) (by norm_num) (by norm_num [sum_range_succ,Nat.factorial]) (by norm_num)
 convert h using 1 <;> norm_num
lemma exp_one_branch:exp (2:ℝ) ≤ (361/500)*(256/25):=by
 have h:=twice_exp_fixed (x:=1) (a:=2719/1000) (b:=361/500*(256/25))
    (by norm_num) (by norm_num) (by norm_num [sum_range_succ,Nat.factorial]) (by norm_num)
 simpa using h
lemma held_rate{s q:ℝ}(sp:0<s)(h:exp (2-1/(2*s^2))≤q*(256/25)):
 exp (((2*s)-1/(2*s))/s)/(2*s)^2≤q/((5/8)*s)^2:=by
 rw[show (2*s-1/(2*s))/s=2-1/(2*s^2) by field_simp <;> ring]
 calc
  _≤(q*(256/25))/(2*s)^2:=div_le_div_of_nonneg_right h (sq_nonneg _)
  _=q/((5/8)*s)^2:=by field_simp <;> ring
lemma capped {m:ℕ}{E D s q z:ℝ}(sp:0<s)(dp:0≤D)(zp:0≤z)
 (rate:exp (2-1/(2*s^2))≤q*(256/25))
 (ellipse:E≤3*D*exp (2*(log (2*s)-(m:ℝ)*(log (2*s)-sinh (log (2*s))/s))))
 (b:3*(256/25)*400000*(((5/8)*s)^2*((m:ℝ)^2*(q/((5/8)*s)^2)^m)*z^303)≤1/10^8):
 (m:ℝ)^2*400000*z^303*E≤1/10^8*D:=by
 rw[exact_contour m (by positivity:0<2*s)] at ellipse
 have hr:=pow_le_pow_left₀ (by positivity) (held_rate sp rate) m
 have pq:=mul_le_mul_of_nonneg_left hr (show 0≤(2*s)^2 by positivity)
 have er:=ellipse.trans (mul_le_mul_of_nonneg_left pq (by positivity))
 have b0:=mul_le_mul_of_nonneg_left er (show (0:ℝ)≤(m:ℝ)^2*400000*z^303 by positivity)
 have b1:=mul_le_mul_of_nonneg_right b dp
 linarith only[b0,b1]
/-- Single physical polar-amplitude bound for an arbitrarily large ordinate:
the exponential in the degree-150 exterior mask is retained, never separately
rounded to infinity at a pole. -/
theorem true_exterior {m k L:ℕ}(hi:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ)
 {θ s z:ℝ}(hs:sin θ≠0)(sl:8/5≤s)(z1:1≤z)(link:z+z⁻¹=2*((5/8)*s))
 (cone:s*L*|sin θ|≤ ↑(m+1)):
 ((m+1:ℕ):ℝ)^2*400000*z^303*modePoint (m:=m) L θ w ≤1/10^8*nativeEnergy m k w:=by
 have sp:0<s:=by linarith
 have c1:1≤(5/8)*s:=by linarith
 have hp:=equation_eight (by omega:1≤m) top w sp (log_nonneg (show 1≤2*s by linarith)) hs cone
 by_cases cut:s≤12/5
 · have sqs:=sq_le_sq₀ sp.le (by norm_num:0≤(12/5:ℝ))
   have bb:2-1/(2*s^2)≤551/288:=by
    have h:=one_div_le_one_div_of_le (by positivity:0<2*s^2) (show 2*s^2≤2*(12/5)^2 by linarith only[sqs.2 cut])
    linarith only[h]
   apply capped sp (enPos m k w) (zero_le_one.trans z1) ((exp_le_exp.mpr bb).trans exp_zero_branch) hp
   exact (near_outer hi c1 z1 link).le
 · have bb:2-1/(2*s^2)≤2:=sub_le_self _ (by positivity)
   apply capped sp (enPos m k w) (zero_le_one.trans z1) ((exp_le_exp.mpr bb).trans exp_one_branch) hp
   exact (far_outer hi (by linarith only[lt_of_not_ge cut]:3/2≤(5/8)*s) z1 link).le
#print axioms true_exterior
end
end SphericalDesigns.Mask.Tail
