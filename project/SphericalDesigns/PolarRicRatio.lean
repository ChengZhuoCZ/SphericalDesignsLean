import SphericalDesigns.PolarRicCeil
namespace SphericalDesigns.Polar.RicCert
open Real
noncomputable section
set_option maxHeartbeats 700000
lemma next_pos (m a k old:ℕ)(cap:4993/5000≤ztop a):0<nextR m a k old:=by
 cases k with
 |zero=>
   by_contra! h;have z:=Nat.eq_zero_of_le_zero h
   have t:=zero_step m a old;rw[z,rp,Nat.cast_zero,zero_div] at t
   have p:0<ztop a:=by linarith only[cap]
   exact (not_lt_of_ge t) (mul_pos (by positivity) p)
 |succ k=>unfold nextR;rw[stepGen_pos _ _ _ _ _ _ (Nat.succ_ne_zero _)];exact lt_of_lt_of_le (by decide:0<1) (Nat.le_max_left _ _)
lemma ratio_point {m a b:ℕ}(m0:60≤m)(cap:4993/5000≤ztop a)(k:ℕ)(hi:m+k≤953):
 rawWave m (m+k+1) (ztop a)≤rp (state m a b (k+1)).ratio*rawWave m (m+k) (ztop a):=by
 induction k with
 |zero=>
  simp only [Nat.add_zero,raw_first_step]
  change _≤rp (nextR m a 0 S)*_
  exact mul_le_mul_of_nonneg_right (zero_step m a S) (Forbidden.nonnegative m0 hi cap)
 |succ k ih=>
  let r:=nextR m a k (state m a b k).ratio
  let u:=nextR m a (k+1) r
  have rp0:0<rp r:=div_pos (by exact_mod_cast next_pos m a k (state m a b k).ratio cap) sf
  have P:0≤rawWave m (m+k+1) (ztop a):=Forbidden.nonnegative m0 (by omega) cap
  have prev:rawWave m (m+k+1) (ztop a)≤rp r*rawWave m (m+k) (ztop a):=ih (by omega)
  have mer:=raw_bonnet m k (ztop a)
  have lift:=positive_step m a (k+1) r (next_pos m a k (state m a b k).ratio cap) (Nat.succ_pos k)
  push_cast at lift
  have lhs:=mul_le_mul_of_nonneg_right lift P
  have rhs:=mul_le_mul_of_nonneg_left prev (show 0≤2*(m:ℝ)+k+1 by positivity)
  have nz:0<((k:ℝ)+2)*rp r:=mul_pos (by positivity) rp0
  apply (mul_le_mul_left nz).mp
  change _ ≤ _*(rp u*rawWave m (m+(k+1)) (ztop a))
  rw[show m+(k+1)=m+k+1 by omega,show m+k+1+1=m+k+2 by omega]
  dsimp[u] at *
  linarith only [lhs,rhs,mul_nonneg (sub_nonneg.mpr mer.le) rp0.le,mul_nonneg (sub_nonneg.mpr mer.ge) rp0.le]
#print axioms ratio_point
end
end SphericalDesigns.Polar.RicCert
