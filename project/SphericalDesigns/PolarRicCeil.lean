import SphericalDesigns.Box954.RicZero
import SphericalDesigns.PolarForbidden
namespace SphericalDesigns.Polar.RicCert
open Real
noncomputable section
set_option maxRecDepth 16384
set_option maxHeartbeats 700000
theorem ceil_mul(n d:ℕ)(d0:0<d):n≤ceil n d*d:=by
 unfold ceil
 have h:=Nat.mod_lt (n+d-1) d0
 have u:=Nat.div_add_mod (n+d-1) d
 rw[Nat.mul_comm d] at u
 omega
lemma sf:0<(S:ℝ):=by norm_num[S]
lemma qf:0<(Q:ℝ):=by norm_num[Q]
lemma bf:0<(B:ℝ):=Nat.cast_pos.mpr (pow_pos (by decide:0<(2:Nat)) _)
lemma fact_eq(k:ℕ):fact k=k.factorial:=by induction k with
 |zero=>rfl
 |succ k h=>simp[fact,h,Nat.factorial_succ]
def ztop(a:ℕ):ℝ:=(Q-2*a:ℕ)/((Q:ℕ):ℝ)
def ampCap(b:ℕ):ℝ:=((4:ℝ)*b*(Q-b:ℕ))/(Q:ℝ)^2
def rp(r:ℕ):ℝ:=(r:ℝ)/S
lemma rp_non(r:ℕ):0≤rp r:=div_nonneg (Nat.cast_nonneg _) sf.le
private lemma cross0 {m p q s r:ℝ}(h:0<q)(g:0<s)(v:m*p*s≤r*q):m*(p/q)≤r/s:=by
 apply (le_div_iff₀ g).mpr
 rw[show m*(p/q)*s=(m*p*s)/q by ring]
 exact (div_le_iff₀ h).mpr v
private lemma numceil(m p q s:Nat)(h:0<q)(g:0<s):
 (2*(m:ℝ)+1)*((p:ℝ)/q)≤(ceil ((2*m+1)*p*s) q:ℝ)/s:=by
 apply cross0 (Nat.cast_pos.mpr h) (Nat.cast_pos.mpr g)
 exact_mod_cast ceil_mul ((2*m+1)*p*s) q h
private lemma numceil0(m a q s:Nat)(h:0<q)(g:0<s):
 (2*(m:ℝ)+1)*(((q-2*a:ℕ):ℝ)/q)≤(ratio0 q s m a:ℝ)/s:=numceil m (q-2*a) q s h g
lemma zero_step(m a old:ℕ):
 (2*(m:ℝ)+1)*ztop a≤rp (nextR m a 0 old):=by
 rw[next_zero,ztop,rp]
 have pq:0<Q:=pow_pos (by decide:0<(2:ℕ)) 22
 have ps:0<S:=pow_pos (by decide:0<(2:ℕ)) 80
 exact numceil0 m a Q S pq ps
lemma positive_step(m a k old:ℕ)(old0:0<old)(kn:0<k):
 (2*((m:ℝ)+k)+1)*ztop a*rp old-(2*m+k:ℕ)≤
 ((k:ℝ)+1)*rp (nextR m a k old)*rp old:=by
 let A:Nat:=(2*(m+k)+1)*(Q-2*a)*old
 let D:Nat:=(2*m+k)*Q*S
 let den:Nat:=(k+1)*Q*old
 let cd:=ceil (S*(A-D)) den
 have ud:0<den:=by dsimp[den];exact Nat.mul_pos (Nat.mul_pos (Nat.succ_pos _) (by decide)) old0
 have v:=ceil_mul (S*(A-D)) den ud
 have c:cd≤nextR m a k old:=by unfold nextR;rw[stepGen_pos _ _ _ _ _ _ kn.ne'];exact Nat.le_max_right _ _
 have vn:=le_trans v (Nat.mul_le_mul_right den c)
 have sub: (A:ℝ)-(D:ℝ)≤(A-D:ℕ):=by
   by_cases e:D≤A
   · rw[Nat.cast_sub e]
   · rw[Nat.sub_eq_zero_of_le (by omega)]
     push_cast;exact sub_nonpos.mpr (show (A:ℝ)≤D by exact_mod_cast (show A≤D by omega))
 have vv:(S:ℝ)*(A-D:ℕ)≤(nextR m a k old:ℝ)*den:=by exact_mod_cast vn
 have all: (S:ℝ)*((A:ℝ)-(D:ℝ))≤(nextR m a k old:ℝ)*den:=(mul_le_mul_of_nonneg_left sub sf.le).trans vv
 dsimp[A,D,den] at all;push_cast at all
 unfold ztop rp;push_cast
 apply (mul_le_mul_left (mul_pos qf (mul_pos sf sf))).mp
 convert all using 1 <;>field_simp[qf.ne',sf.ne'] <;>ring
#print axioms positive_step
end
end SphericalDesigns.Polar.RicCert
