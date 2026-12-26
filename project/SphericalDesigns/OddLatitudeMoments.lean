import SphericalDesigns.LatitudeAllMoments
namespace SphericalDesigns.Construction.Latitude
open Real
noncomputable section
set_option maxHeartbeats 500000
def oddDiff (n:ℕ)(m z s p:ℝ):ℝ:=
  (m+1)/2*(z-s/p)^n+(m-1)/2*(z+p*s)^n-m/2*((z-s)^n+(z+s)^n)

theorem odd_scale {m:ℝ}(hm:680<m) :
   let p:=sqrt ((m+1)/(m-1))
   (1≤p ∧ p<1002/1000 ∧ m*(p-1)<101/100 ∧ (m-1)*p^2=m+1):=by
  let p:=sqrt ((m+1)/(m-1));change 1≤p ∧ _
  have a:0<m-1:=by linarith
  have b:0≤(m+1)/(m-1):=by apply div_nonneg <;> linarith
  have eq:p^2=(m+1)/(m-1):=sq_sqrt b
  have eq':(m-1)*p^2=m+1:=by rw[eq];field_simp
  have hp:0≤p:=sqrt_nonneg _
  have gp:1≤p:=by
    have t:1≤p^2:=by rw[eq];apply (le_div_iff₀ a).mpr;linarith
    exact (sq_le_sq₀ (by norm_num : (0:ℝ)≤1) hp).mp (by simpa using t) 
  have upper:p < 1002/1000:=by
    apply lt_of_not_ge;intro z
    have k:((1002/1000:ℝ)^2)*(m-1)≤p^2*(m-1):=by gcongr
    nlinarith only[k,eq',hm]
  have ee:(m-1)*(p-1)*(p+1)=2:=by nlinarith only[eq']
  have z:(m-1)*(p-1)≤1:=by
    have hh:=mul_le_mul_of_nonneg_left (show 2≤p+1 by linarith) (mul_nonneg a.le (sub_nonneg.mpr gp))
    linarith
  exact ⟨gp,upper,by nlinarith only[z,upper],eq'⟩

theorem odd_zero_low (n:Fin 3){m p:ℝ}(m1:1<m)(p1:1≤p)(eq:(m-1)*p^2=m+1)(z s:ℝ):
    oddDiff n m z s p=0:=by
  have pp:p≠0:=by linarith
  fin_cases n
  · simp[oddDiff];ring
  · simp[oddDiff];field_simp;linear_combination s*eq
  · simp[oddDiff];field_simp
    linear_combination (s^2*p^2+2*p*z*s-s^2)*eq

/-- For every order, change in the two weighted powers caused by the odd
ring population, retaining its exact mean and second moment. -/
theorem odd_difference_bound (n:ℕ){m z s p R:ℝ}(hm:1≤m)(hp:1≤p)(hr:0≤s)
    (spread:|z|+p*s≤R)(change:m*(p-1)≤101/100):
    |oddDiff n m z s p|≤(1+(101/100)*(n:ℝ))*R^n:=by
  have pp:0<p:=by linarith
  have ss:s≤p*s:=by simpa using mul_le_mul_of_nonneg_right hp hr
  have u:s/p≤s:=by apply (div_le_iff₀ pp).mpr;linarith
  have sp:s≤R:=by linarith[abs_nonneg z]
  have Rpos:0≤R:=hr.trans sp
  have d0:0≤s/p:=div_nonneg hr pp.le
  have dn:0≤s-s/p:=sub_nonneg.mpr u
  have dr:s-s/p≤(p-1)*s:=by
    have a:s-s/p=(p-1)*(s/p):=by field_simp
    rw[a];exact mul_le_mul_of_nonneg_left u (by linarith)
  have bound (x:ℝ)(x0:0≤x)(xl:x≤p*s) : (|z-x|≤R) ∧ (|z+x|≤R) :=by
    constructor
    · apply (abs_sub z x).trans;rw[abs_of_nonneg x0];linarith
    · apply (abs_add_le z x).trans;rw[abs_of_nonneg x0];linarith
  have t:0≤(p-1)*s:=mul_nonneg (by linarith) hr
  have dec (a b:ℝ)(ha:|a|≤R)(hb:|b|≤R)(diff:|a-b|≤(p-1)*s):
      |a^n-b^n|≤(p-1)*s*n*R^(n-1):=by
    apply (abs_pow_sub_pow_le a b n).trans
    gcongr;exact max_le ha hb
  have left:=dec (z-s/p) (z-s) (bound _ d0 (u.trans ss)).1 (bound _ hr ss).1
    (by rw[show z-s/p-(z-s)=s-s/p by ring,abs_of_nonneg dn];exact dr)
  have right:=dec (z+p*s) (z+s) (bound _ (hr.trans ss) le_rfl).2 (bound _ hr ss).2
    (by rw[show z+p*s-(z+s)=(p-1)*s by ring,abs_of_nonneg t])
  have count:|(z-s/p)^n/2-(z+p*s)^n/2|≤R^n:=by
    apply (abs_sub ..).trans
    rw[abs_div,abs_div,abs_pow,abs_pow,abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith only[pow_le_pow_left₀ (abs_nonneg _) (bound _ d0 (u.trans ss)).1 n,
      pow_le_pow_left₀ (abs_nonneg _) (bound _ (hr.trans ss) le_rfl).2 n]
  have eq:oddDiff n m z s p=((z-s/p)^n/2-(z+p*s)^n/2)+
      m/2*(((z-s/p)^n-(z-s)^n)+((z+p*s)^n-(z+s)^n)):=by unfold oddDiff;ring
  by_cases zero:n=0
  · subst n;simp[oddDiff];rw[show (m+1)/2+(m-1)/2-m/2*(1+1)=0 by ring];norm_num
  · have id:n-1+1=n:=by omega
    have spow:s*R^(n-1)≤R^n:=by calc
        _ ≤ R*R^(n-1):=mul_le_mul_of_nonneg_right sp (pow_nonneg Rpos (n-1))
        _ = R^n:=by rw[←pow_succ',id]
    have cross:=mul_le_mul change spow (mul_nonneg hr (pow_nonneg Rpos _)) (by norm_num)
    rw[eq];apply (abs_add_le ..).trans
    rw[abs_mul,abs_of_nonneg (show 0≤m/2 by linarith)]
    have ab:|((z-s/p)^n-(z-s)^n)+((z+p*s)^n-(z+s)^n)|≤
        2*((p-1)*s*n*R^(n-1)):=by linarith only[abs_add_le ((z-s/p)^n-(z-s)^n) ((z+p*s)^n-(z+s)^n),left,right]
    nlinarith only[count,mul_le_mul_of_nonneg_left ab (show 0≤m/2 by linarith),
      mul_le_mul_of_nonneg_right cross (Nat.cast_nonneg (α:=ℝ) n)]

end
end SphericalDesigns.Construction.Latitude
