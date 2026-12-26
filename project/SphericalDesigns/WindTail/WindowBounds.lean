import SphericalDesigns.WindTail.WindowL1
namespace SphericalDesigns.Mask.Tail
open Real Coefficients
noncomputable section
set_option maxHeartbeats 900000
lemma sums {x v d:ℝ}(vp:0≤v)(dp:0≤d)(ct:∀ (i:ℕ), i ≤ 150 → abs (cheb i x) ≤ v)(cd:∀ (i:ℕ), i ≤ 150 → abs (dv i x) ≤ d):
 |Mone x|≤4*v ∧ |Mtwo x|≤4*v ∧ |Bwin x|≤4*v ∧ |Mone' x|≤4*d ∧ |Mtwo' x|≤4*d:=by
 have actual (p:List ℤ)(k:p.length=151)(h:mass p≤4*10^14):
   (abs (src 0 x p/10^14)≤4*v ∧ abs (ds 0 x p/10^14)≤4*d):=by
   have h1:=src_cap (k:=0) p x v (fun i _ hi=>ct i (by omega))
   have h2:=ds_cap (k:=0) p x d (fun i _ hi=>cd i (by omega))
   have h3:(mass p:ℝ)≤4*10^14:=by exact_mod_cast h
   have X:=mul_le_mul_of_nonneg_right h3 vp
   have Y:=mul_le_mul_of_nonneg_right h3 dp
   simp only[abs_div,abs_of_pos (by norm_num:0<(10:ℝ)^14)]
   constructor <;>apply (div_le_iff₀ (by norm_num:0<(10:ℝ)^14)).2 <;>linarith only[h1,h2,X,Y]
 obtain ⟨ha,hb,hc⟩:=original_mass
 obtain ⟨na,nb,nc⟩:=original_length
 have a:=actual cone na ha
 have b:=actual ctwo nb hb
 have c:=actual cbase nc hc
 rw[original_one,original_two,original_base,D1,D2]
 exact ⟨a.1,b.1,c.1,a.2,b.2⟩
lemma windows_z {z x:ℝ}(z1:1≤z)(xz:|5*x/8|≤z)(tc:∀i,|tv i (5*x/8)|≤z^i):
 |Mone x|≤4*z^150 ∧ |Mtwo x|≤4*z^150 ∧ |Bwin x|≤4*z^150 ∧
 |Mone' x|≤56250*z^150 ∧ |Mtwo' x|≤56250*z^150:=by
 have h:=sums (x:=x) (v:=z^150) (d:= (5/8)*150^2*z^150) (by positivity) (by positivity)
 have dvlim (i:ℕ)(hi:i≤150):|dv i x|≤5/8*150^2*z^150:=by
   cases i with
   |zero=>simp[dv];positivity
   |succ k=>
    have U:=uv_general (zero_le_one.trans z1) xz tc k
    have bound: (k:ℝ)+1≤150:=by exact_mod_cast hi
    have pp:=pow_le_pow_right₀ z1 (show k≤150 by omega)
    have V:=mul_le_mul bound pp (pow_nonneg (zero_le_one.trans z1) _) (by norm_num:0≤(150:ℝ))
    have Z:=mul_le_mul bound (U.trans V) (abs_nonneg _) (by norm_num:0≤(150:ℝ))
    simp only[dv,abs_mul,abs_of_nonneg (show (0:ℝ)≤5/8 by norm_num),abs_of_nonneg (show 0≤(k:ℝ)+1 by positivity)]
    linarith only[Z]
 have F:=h (fun i hi=>(tc i).trans (pow_le_pow_right₀ z1 hi)) dvlim
 rw[show 4*((5/8:ℝ)*150^2*z^150)=56250*z^150 by ring] at F
 exact F
lemma windows_near {x:ℝ}(h:|x|≤6/5):
 |Mone x|≤4 ∧ |Mtwo x|≤4 ∧ |Bwin x|≤4 ∧ |Mone' x|≤750 ∧ |Mtwo' x|≤750:=by
 have pu:|5*x/8|≤3/4:=by rw[abs_div,abs_mul];norm_num;linarith
 have F:=sums (x:=x) (v:=1) (d:=375/2) (by norm_num) (by norm_num)
    (fun i _=>tv_inside i (by linarith only[pu]))
 have D(i:ℕ)(hi:i≤150):|dv i x|≤375/2:=by
   cases i with
   |zero=>norm_num[dv]
   |succ k=>
    have bound:(k:ℝ)+1≤150:=by exact_mod_cast hi
    have g:=mul_le_mul bound (uv_inside_sharp k pu) (abs_nonneg _) (by norm_num:0≤(150:ℝ))
    simp only[dv,abs_mul,abs_of_nonneg (show (0:ℝ)≤5/8 by norm_num),abs_of_nonneg (show 0≤(k:ℝ)+1 by positivity)]
    linarith only[g]
 convert F D using 1 <;>norm_num
#print axioms windows_near
#print axioms windows_z
end
end SphericalDesigns.Mask.Tail
