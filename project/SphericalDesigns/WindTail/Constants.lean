import SphericalDesigns.RationalEllipseRate
namespace SphericalDesigns.Mask.Tail
open Real Finset
noncomputable section
set_option maxRecDepth 65000
set_option maxHeartbeats 700000
/-- Evaluating a fixed rational ellipse avoids rounded arcosh and gives a
slightly stronger estimate than the displayed 2.7e-7. -/
lemma half_exp_bound {r u q z:ℝ} (rp:0<r)(hx:z=((r-1/r)/u)/2)(zp:0≤z)(zu:z≤1)
 (num:(∑i∈range 10,z^i/(i.factorial:ℝ))+z^10*((10:ℝ)+1)/(Nat.factorial 10*10)≤q):
 exp ((r-1/r)/u)/(r^2)≤q^2/r^2:=by
 have h:= exp_bound' (n:=10) zp zu (by decide)
 have ez:exp z≤q:=h.trans num
 rw[←show 2*z=(r-1/r)/u by rw[hx];ring,show (2:ℝ)*z=z+z by ring,exp_add,←sq]
 exact div_le_div_of_nonneg_right ((sq_le_sq₀ (exp_pos _).le ((exp_pos _).le.trans ez)).mpr ez) (sq_nonneg _)
lemma descend {q:ℝ}(qp:0≤q)(p:ℕ)(step:(311/310:ℝ)^p*q≤1)(m:ℕ)(hm:310≤m):
 (m:ℝ)^p*q^m≤(310:ℝ)^p*q^310:=by
 induction m,hm using Nat.le_induction with
 | base => rfl
 | succ i hi ih =>
   have lo:(310:ℝ)≤ i:=by exact_mod_cast hi
   have j:(i:ℝ)+1≤(311/310)*i:=by linarith only[lo]
   have jp:=pow_le_pow_left₀ (by positivity) j p
   rw[mul_pow] at jp
   have b:=mul_le_mul_of_nonneg_right jp qp
   have h:=mul_le_mul_of_nonneg_right step (pow_nonneg (Nat.cast_nonneg (α:=ℝ) i) p)
   rw[one_mul] at h
   rw[Nat.cast_succ,pow_succ q]
   have c:((i:ℝ)+1)^p*q≤(i:ℝ)^p:=by linarith only[b,h]
   calc
    _=(((i:ℝ)+1)^p*q)*q^i:=by ring
    _≤_:= (mul_le_mul_of_nonneg_right c (pow_nonneg qp _)).trans ih

theorem rate_near : exp (((171/100:ℝ)-1/(171/100:ℝ))/(287/250:ℝ))/(171/100:ℝ)^2≤(45567/50000:ℝ):=by
 have h:=half_exp_bound (r:=(171/100:ℝ)) (u:=(287/250:ℝ)) (q:=(1632433301/1000000000:ℝ)) (z:=(96205/196308:ℝ))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [sum_range_succ,Nat.factorial])
 exact h.trans (by norm_num)
theorem cap_near{m:ℕ}(hm:310≤m):3*(171/100:ℝ)^2*((m:ℝ)^2*(45567/50000:ℝ)^m) < 27/10^8:=by
 have h:=descend (q:=(45567/50000:ℝ)) (by norm_num) 2 (by norm_num) m hm
 apply lt_of_le_of_lt (mul_le_mul_of_nonneg_left h (show 0≤3*(171/100:ℝ)^2 by positivity))
 have realcomp := (Rat.cast_lt (K:=ℝ)).2 (show 3*(171/100:ℚ)^2*((310:ℚ)^2*(45567/50000:ℚ)^310) < 27/10^8 by decide +kernel)
 push_cast at realcomp
 exact realcomp

theorem rate_far : exp (((46/25:ℝ)-1/(46/25:ℝ))/(119/100:ℝ))/(46/25:ℝ)^2≤(87809/100000:ℝ):=by
 have h:=half_exp_bound (r:=(46/25:ℝ)) (u:=(119/100:ℝ)) (q:=(1724189411/1000000000:ℝ)) (z:=(213/391:ℝ))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [sum_range_succ,Nat.factorial])
 exact h.trans (by norm_num)
theorem cap_far{m:ℕ}(hm:310≤m):3*(46/25:ℝ)^2*((m:ℝ)^4*(87809/100000:ℝ)^m) < 3/10^7:=by
 have h:=descend (q:=(87809/100000:ℝ)) (by norm_num) 4 (by norm_num) m hm
 apply lt_of_le_of_lt (mul_le_mul_of_nonneg_left h (show 0≤3*(46/25:ℝ)^2 by positivity))
 have realcomp := (Rat.cast_lt (K:=ℝ)).2 (show 3*(46/25:ℚ)^2*((310:ℚ)^4*(87809/100000:ℚ)^310) < 3/10^7 by decide +kernel)
 push_cast at realcomp
 exact realcomp

theorem rate_trans : exp (((93/50:ℝ)-1/(93/50:ℝ))/(6/5:ℝ))/(93/50:ℝ)^2≤(2719/3125:ℝ):=by
 have h:=half_exp_bound (r:=(93/50:ℝ)) (u:=(6/5:ℝ)) (q:=(216870283/125000000:ℝ)) (z:=(6149/11160:ℝ))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [sum_range_succ,Nat.factorial])
 exact h.trans (by norm_num)
theorem cap_trans{m:ℕ}(hm:310≤m):3*(93/50:ℝ)^2*((m:ℝ)^2*(2719/3125:ℝ)^m) < 19/10^14:=by
 have h:=descend (q:=(2719/3125:ℝ)) (by norm_num) 2 (by norm_num) m hm
 apply lt_of_le_of_lt (mul_le_mul_of_nonneg_left h (show 0≤3*(93/50:ℝ)^2 by positivity))
 have realcomp := (Rat.cast_lt (K:=ℝ)).2 (show 3*(93/50:ℚ)^2*((310:ℚ)^2*(2719/3125:ℚ)^310) < 19/10^14 by decide +kernel)
 push_cast at realcomp
 exact realcomp

#print axioms cap_near
#print axioms rate_near
end
end SphericalDesigns.Mask.Tail
