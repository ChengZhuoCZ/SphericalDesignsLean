import SphericalDesigns.LatitudeBetaCharacteristic
import SphericalDesigns.LatitudeParameterTaylor
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1700000
def moments:ℕ→ℚ
 | 0=>1
 | n+1=>moments n*(2*n+1)/(400*(2*n+25))
theorem even_exact(n:ℕ):mom (2*n)=((moments n:ℚ):ℝ):=by
 induction n with
 |zero=>simp[moments,mom_zero]
 |succ n ih=>
   have h:=recurrence (2*n);rw[ih] at h
   rw[moments];push_cast
   rw[Nat.mul_succ]
   apply (eq_div_iff (by positivity)).mpr
   unfold D at h;push_cast at h;linear_combination 400*h
def momentQ(n:ℕ):ℚ:=if n%2=0 then moments (n/2) else 0
lemma valueQ(n:ℕ):mom n=((momentQ n:ℚ):ℝ):=by
 unfold momentQ;split_ifs with h
 · conv_lhs => rw[show n=2*(n/2) by omega]
   exact even_exact _
 · conv_lhs => rw[show n=2*(n/2)+1 by omega]
   simp only[odd,Rat.cast_zero]
lemma dens_pos{x:ℝ}(h:x∈Set.Icc (-D) D):0≤dens x:=by
 have m:=abs_le.mpr h;unfold dens
 have z:0≤D^2-x^2:=by nlinarith only[sq_abs x,pow_le_pow_left₀ (abs_nonneg x) m 2]
 exact mul_nonneg (by norm_num[C0]) (pow_nonneg z _)
def rc(s:ℝ):ℝ:=∫x in (-D)..D,dens x*Real.cos (s*x)
theorem real_characteristic(s:ℝ):bchar s=(rc s:ℂ):=by
 rw[compact_char];unfold rc;rw[←intervalIntegral.integral_ofReal]
 let f:=fun x:ℝ=>(dens x:ℂ)*(Real.sin (s*x):ℂ)
 have ng:∀x:ℝ,f (-x)= -f x:=by intro x;unfold f dens;rw[mul_neg,Real.sin_neg];push_cast;ring
 have h:=intervalIntegral.integral_comp_neg (a:= -D) (b:=D) f
 rw[neg_neg] at h;simp only[ng,intervalIntegral.integral_neg] at h
 have z:(∫x in -D..D,f x)=0:=by linear_combination (norm:=ring) -(1/2:ℂ)*h
 have wr(x:ℝ):W s x=(Real.cos (s*x):ℂ)+(Real.sin (s*x):ℂ)*I:=by
  unfold W;rw[show (s:ℂ)*I*x=((s*x:ℝ):ℂ)*I by push_cast;ring,Complex.exp_mul_I];push_cast;ring
 have re(x:ℝ):(dens x:ℂ)*W s x=((dens x*Real.cos (s*x):ℝ):ℂ)+f x*I:=by rw[wr];unfold f;push_cast;ring
 simp_rw[re]
 rw[intervalIntegral.integral_add,intervalIntegral.integral_mul_const,z,zero_mul,add_zero]
 · exact (show Continuous (fun x:ℝ=>((dens x*Real.cos (s*x):ℝ):ℂ)) by unfold dens;fun_prop).intervalIntegrable ..
 · exact (show Continuous (fun x:ℝ=>f x*I) by unfold f dens;fun_prop).intervalIntegrable ..
def signq : ℕ→ℤ
 | 0=>1
 | 1=>0
 | n+2=> -signq n
lemma evenSign(n:ℕ):(BoxFFT.Param.angleTerms n 0).2=(signq n:ℝ):=by
 induction n using Nat.twoStepInduction with
 | zero=>simp[signq,BoxFFT.Param.angleTerms]
 | one=>simp[signq,BoxFFT.Param.angleTerms]
 | more n _ _=>simp[BoxFFT.Param.angleTerms,signq, *]
def poly(n:ℕ)(s:ℝ):ℝ:=∑j∈range (n+1),((signq j:ℝ)*s^j/(j.factorial:ℝ))*(momentQ j:ℝ)
theorem series_error(n:ℕ)(s:ℝ):
 |rc s-poly n s|≤(|s| * D)^(n+1)/((n+1).factorial:ℝ):=by
 let a:=fun j:ℕ=>(signq j:ℝ)*s^j/(j.factorial:ℝ)
 let p:=fun x:ℝ=>∑j∈range (n+1),a j*x^j
 have pp(x:ℝ):BoxFFT.Param.trigPoly false n (0*x) (s*x)=p x:=by
  unfold BoxFFT.Param.trigPoly p;apply sum_congr rfl;intro j _
  simp only[Bool.false_eq_true,ite_false,zero_mul,evenSign,mul_pow];unfold a;ring
 have point(x:ℝ):|Real.cos (s*x)-p x|≤|s*x|^(n+1)/((n+1).factorial:ℝ):=by
  have h:=BoxFFT.Param.source_series false n 0 x s;rw[pp] at h;simpa[BoxFFT.Param.tf] using h
 have form:(∫x in -D..D,dens x * p x)=poly n s:=by
  rw[show (fun x:ℝ=>dens x*p x)=fun x=>∑j∈range (n+1),a j*(dens x*x^j) by
      funext x;unfold p;rw[Finset.mul_sum];apply sum_congr rfl;intro j hj;ring]
  rw[intervalIntegral.integral_finset_sum];unfold poly;apply sum_congr rfl;intro j _
  · rw[intervalIntegral.integral_const_mul];change _*mom j=_;rw[valueQ]
  · intro j _;exact (show Continuous (fun x:ℝ=>a j*(dens x*x^j)) by unfold dens;fun_prop).intervalIntegrable ..
 have pcont:Continuous p:=continuous_finset_sum _ fun j _=>continuous_const.mul (continuous_id.pow _)
 let R:ℝ:=(|s| * D)^(n+1)/((n+1).factorial:ℝ)
 have dm:(∫x in -D..D,dens x*R)= R:=by
  rw[intervalIntegral.integral_mul_const]
  have h:=mom_zero;simp only[mom,pow_zero,mul_one] at h;rw[h,one_mul]
 rw[←form];unfold rc
 have fc:Continuous (fun x:ℝ=>dens x*Real.cos (s*x)):=by unfold dens;fun_prop
 have gc:Continuous (fun x:ℝ=>dens x*p x):=dens_ct.mul pcont
 rw[←intervalIntegral.integral_sub (fc.intervalIntegrable ..) (gc.intervalIntegrable ..)]
 rw[←Real.norm_eq_abs];change _≤R;rw[←dm]
 apply intervalIntegral.norm_integral_le_of_norm_le (by linarith[dpos]) _ ((dens_ct.mul continuous_const).intervalIntegrable ..)
 apply Filter.Eventually.of_forall;intro x hx
 have h:x∈Set.Icc (-D) D:=⟨hx.1.le,hx.2⟩
 rw[←mul_sub,Real.norm_eq_abs,abs_mul,abs_of_nonneg (dens_pos h)]
 apply mul_le_mul_of_nonneg_left _ (dens_pos h)
 apply (point x).trans;unfold R;rw[abs_mul];gcongr;exact abs_le.mpr h
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
