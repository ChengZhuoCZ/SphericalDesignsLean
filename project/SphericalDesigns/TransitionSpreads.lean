import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom
open Real
noncomputable section
namespace Raw
private theorem leveraged {s U z M T Q:ℝ}(sp:0≤s)(su:s≤U)(z0:|z|≤M)
    (qpos:0≤Q)(room:M<T)(strict:Q*U<(T-M)^2):
    |z|+sqrt Q*sqrt s<T:=by
  have e:(sqrt Q*sqrt s)^2 < (T-M)^2:=by rw[mul_pow,sq_sqrt qpos,sq_sqrt sp];exact (mul_le_mul_of_nonneg_left su qpos).trans_lt strict
  have b:= (sq_lt_sq₀ (mul_nonneg (sqrt_nonneg _) (sqrt_nonneg _)) (by linarith:0≤T-M)).1 e
  linarith

/-- The factor introduced when two nearly balanced integer children lift the
same pair of moments. It is independent of input rounding. -/
lemma odd_split_le {m r:ℝ}(hr:1<r)(hm:r≤m):
    sqrt ((m+1)/(m-1))≤sqrt ((r+1)/(r-1)):=by
  apply sqrt_le_sqrt
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith only[hm]

private theorem spread_at {r:Raw}{m0:ℤ}{m X Y Q T:ℝ}{d:ℕ}(h:r.checkCell m0 d)
    (hd:0<d)(inside:r.represented X Y)(hm:(m0:ℝ)≤m)(exactMass:d<21→m=(m0:ℝ))
    (q:0≤Q)(room:(r.zm m0:ℝ)<T)(bound:Q*(1/4+2*(r.vu m0:ℝ)) < (T-(r.zm m0:ℝ))^2):
    |X/m|+sqrt Q*sqrt (1/4+2*(Y/m)-(X/m)^2)<T:=by
  have h0:=physical r h hd inside hm exactMass
  obtain ⟨zm,_,yu⟩:=normalize r h inside hm exactMass
  apply leveraged (by linarith[h0.1]) _ zm q room bound
  nlinarith only[yu,sq_nonneg (X/m)]

theorem spread40 {r:Raw}{m0:ℤ}{m X Y:ℝ}(h:r.checkCell m0 40)(more:r.monomialCell m0 40)
    (inside:r.represented X Y)(hm:(m0:ℝ)≤m):
    680<m ∧ |X/m|+sqrt ((m+1)/(m-1))*sqrt (1/4+2*(Y/m)-(X/m)^2)<62/100:=by
  obtain ⟨M,sq,room⟩:=more.2.2.1 rfl
  have mp:680<m:=lt_of_lt_of_le (by exact_mod_cast M) hm
  have R: (r.zm m0:ℝ)<62/100:=by have s:=(Rat.cast_lt (K:=ℝ)).2 room;push_cast at s;exact s
  have q: ((1002/1000:ℝ)^2)*(1/4+2*(r.vu m0:ℝ))<(62/100-(r.zm m0:ℝ))^2:=by
    have s:=(Rat.cast_lt (K:=ℝ)).2 sq;push_cast at s;exact s
  have strict:=spread_at h (by decide) inside hm (by omega) (sq_nonneg (1002/1000:ℝ)) R q
  have low:=odd_split_le (by norm_num:1<(680:ℝ)) mp.le
  have comp:sqrt ((680+1)/(680-1):ℝ)≤sqrt ((1002/1000:ℝ)^2):=sqrt_le_sqrt (by norm_num)
  exact ⟨mp,lt_of_le_of_lt (add_le_add_left (mul_le_mul_of_nonneg_right (low.trans comp) (sqrt_nonneg _)) _) strict⟩

theorem spread125 {r:Raw}{m0:ℤ}{m X Y:ℝ}(h:r.checkCell m0 125)(more:r.monomialCell m0 125)
    (inside:r.represented X Y)(hm:(m0:ℝ)≤m):
    1900<m ∧ |X|<10 ∧ |Y|<22 ∧ |X/m|+sqrt ((m+1)/(m-1))*sqrt (1/4+2*(Y/m)-(X/m)^2)<6/10:=by
  obtain ⟨M,ax,ay,sq,room⟩:=more.2.2.2 rfl
  have mp:1900<m:=lt_of_lt_of_le (by exact_mod_cast M) hm
  have R: (r.zm m0:ℝ)<6/10:=by have s:=(Rat.cast_lt (K:=ℝ)).2 room;push_cast at s;exact s
  have q: (1901/1899:ℝ)*(1/4+2*(r.vu m0:ℝ))<(6/10-(r.zm m0:ℝ))^2:=by
    have s:=(Rat.cast_lt (K:=ℝ)).2 sq;push_cast at s;exact s
  have strict:=spread_at h (by decide) inside hm (by omega) (by norm_num : (0:ℝ)≤1901/1899) R q
  have low:=odd_split_le (by norm_num:1<(1900:ℝ)) mp.le
  have comp:sqrt ((1900+1)/(1900-1):ℝ)≤sqrt (1901/1899:ℝ):=sqrt_le_sqrt (by norm_num)
  have abs_bound (a b:ℤ){N:ℤ}{v:ℝ}(l:(a:ℝ)≤10^6*v)(u:10^6*v≤(b:ℝ))
        (n:max |a| |b|<N):(v < (N:ℝ)/10^6) ∧ (-(N:ℝ)/10^6 < v):=by
    have aa:-(N:ℝ)<(a:ℝ):=by exact_mod_cast (abs_lt.mp (lt_of_le_of_lt (le_max_left ..) n)).1
    have bb:(b:ℝ)<N:=by exact_mod_cast ((le_abs_self _).trans_lt ((le_max_right ..).trans_lt n))
    constructor <;> linarith
  have x:=abs_bound _ _ inside.1 inside.2.1 ax
  have y:=abs_bound _ _ inside.2.2.1 inside.2.2.2 ay
  refine ⟨mp,?_,?_,lt_of_le_of_lt (add_le_add_left (mul_le_mul_of_nonneg_right (low.trans comp) (sqrt_nonneg _)) _) strict⟩
  · rw[abs_lt];norm_num at x;constructor <;> linarith
  · rw[abs_lt];norm_num at y;constructor <;> linarith
end Raw
end
end SphericalDesigns.Construction.Transition.Geom
