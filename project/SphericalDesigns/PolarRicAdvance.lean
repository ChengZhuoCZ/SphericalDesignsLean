import SphericalDesigns.PolarRicEnergy
namespace SphericalDesigns.Polar.RicCert
open Real Finset
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 8192
private lemma coreNG(w r m k s:ℕ)(s0:0<s):
 (w:ℝ)*(2*(m+k)+3)*(m+k)*(k+1)*((r:ℝ)/s)^2 ≤
 (ceil (w*(2*(m+k)+3)*(m+k)*(k+1)*r^2) (s^2*(2*(m+k)+1)*(m+k+2)*(2*m+k+1)):ℝ)*
 (2*(m+k)+1)*(m+k+2)*(2*m+k+1):=by
 have den:0<s^2*(2*(m+k)+1)*(m+k+2)*(2*m+k+1):=by positivity
 have h:=ceil_mul (w*(2*(m+k)+3)*(m+k)*(k+1)*r^2) _ den
 let c:=ceil (w*(2*(m+k)+3)*(m+k)*(k+1)*r^2) (s^2*(2*(m+k)+1)*(m+k+2)*(2*m+k+1))
 have t:(w:ℝ)*(2*(m+k)+3)*(m+k)*(k+1)*r^2≤(c:ℝ)*((s:ℝ)^2*(2*(m+k)+1)*(m+k+2)*(2*m+k+1)):=by exact_mod_cast h
 have sf':0<(s:ℝ):=Nat.cast_pos.mpr s0
 apply (mul_le_mul_left (sq_pos_of_pos sf')).mp
 change _≤(s:ℝ)^2*((c:ℝ)*(2*(m+k)+1)*(m+k+2)*(2*m+k+1))
 convert t using 1 <;>field_simp[sf'.ne'] <;>ring

lemma numeric_next(m k r w:ℕ):
 (w:ℝ)*(2*(m+k)+3)*(m+k)*(k+1)*(rp r)^2≤
 (nextW m k r w:ℝ)*(2*(m+k)+1)*(m+k+2)*(2*m+k+1):=
 coreNG w r m k S (pow_pos (by decide:0<(2:Nat)) _)

lemma state_amp(m a b k:ℕ)(m0:60≤m)(hi:m+k≤953)(cap:4993/5000≤ztop a):
 mass m a b k ≤ ((state m a b k).amp:ℝ)/B:=by
 induction k with
 |zero=>exact start_amp m a b (by omega)
 |succ k ih=>
  let n:ℝ:=m+k
  let r:Nat:=(state m a b (k+1)).ratio
  let w:Nat:=(state m a b k).amp
  let nx:=nextW m k r w
  have p:0<(2*n+1)*(n+2)*(2*m+k+1):=by dsimp[n];positivity
  have mask:0≤(2*n+3)*n*(k+1):=by dsimp[n];positivity
  have mh:0<m:=by omega
  have hW:mass m a b k≤(w:ℝ)/B:=ih (by omega)
  have hU:=ratio_point (m:=m) (a:=a) (b:=b) m0 cap k (by omega)
  have h0:0≤rawWave m (m+k+1) (ztop a):=Forbidden.nonnegative m0 (by omega) cap
  have up: (rawWave m (m+k+1) (ztop a))^2≤(rp r)^2*(rawWave m (m+k) (ztop a))^2:=by
   rw[←mul_pow]
   exact (sq_le_sq₀ h0 (h0.trans hU)).mpr hU
  have t:=transport m k mh
  have A:0≤(ampCap b)^m:=pow_nonneg (amp_non _) _
  have aq:=mul_le_mul_of_nonneg_left up (mul_nonneg (pref_non m (k+1)) A)
  have rr:0≤(rp r)^2:=sq_nonneg _
  have step: (2*n+1)*(n+2)*(2*m+k+1)*mass m a b (k+1)≤
     ((2*n+3)*n*(k+1))*(rp r)^2*mass m a b k:=by
   apply (mul_le_mul_of_nonneg_left aq p.le).trans_eq
   unfold mass;dsimp only at t;dsimp[n]
   linear_combination ((ampCap b)^m*(rp r)^2*(rawWave m (m+k) (ztop a))^2)*t
  have wd:=numeric_next m k r w
  change mass m a b (k+1)≤(nx:ℝ)/B
  apply (mul_le_mul_left p).mp
  apply step.trans
  calc _≤((2*n+3)*n*(k+1))*(rp r)^2*((w:ℝ)/B):=mul_le_mul_of_nonneg_left hW (mul_nonneg mask rr)
       _≤_:=by
        apply (mul_le_mul_left bf).mp
        convert wd using 1 <;>field_simp[bf.ne'] <;>ring
#print axioms state_amp
end
end SphericalDesigns.Polar.RicCert
