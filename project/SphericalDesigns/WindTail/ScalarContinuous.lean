import SphericalDesigns.WindTail.ContinuousSupport
import SphericalDesigns.WindTail.ScalarDensity
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Coefficients SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1600000
theorem scalar_total {r k L:ℕ}(top:r+2+k<L)(high:310≤r+2)(w:Fin (k+1)→ℂ):
 (∫y in (0:ℝ)..π*L,wScale L y*gDensity r k L w y)≤1051/1000*nativeEnergy (r+1) k w:=by
 let M:ℝ:=r+2
 let D:=nativeEnergy (r+1) k w
 let J:=modeDensity r k L w
 let G:=gDensity r k L w
 let E:=fun y=>wScale L y*G y-105/100*(wScale L y*J y)
 let K:=16*(27/10^8)*D/M^2
 have mh:310≤M:=by dsimp[M];exact_mod_cast high
 have mp:0<M:=by linarith
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have lm:M≤L:=by dsimp[M];exact_mod_cast (by omega:r+2≤L)
 have d0:0≤D:=enPos ..
 have kp:0≤K:=by dsimp[K];positivity
 have ws:Continuous (wScale L):=by unfold wScale;fun_prop
 have gc:=ws.mul (g_cont top high w)
 have jc:=ws.mul (mode_cont r k L w)
 have ce:Continuous E:=gc.sub (continuous_const.mul jc)
 have JP(y:ℝ):0≤J y:=by dsimp[J,modeDensity];rw[←norm_mode];positivity
 have iw(y:ℝ)(hy:y∈Icc 0 (π*L)):0≤wScale L y:=
  mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg hy.1 lp.le) ((div_le_iff₀ lp).mpr hy.2))
 have inner(y:ℝ)(hy:y∈Icc 0 (π*L))(hh:xScale M L y≤116/100):E y≤0:=by
   have wc:=iw y hy
   have x0:0≤xScale M L y:=div_nonneg mp.le wc
   have cc:=(continuous_certificates _ x0 hh).1
   have A:=mul_le_mul_of_nonneg_right cc.le (JP y)
   have B:=mul_le_mul_of_nonneg_left A wc
   change wScale L y*(Bwin (xScale M L y)^2*J y)-105/100*(wScale L y*J y)≤0
   linarith only[B]
 have outer(y:ℝ)(hy:y∈Icc 0 (π*L))(hh:116/100<xScale M L y):G y≤K ∧ wScale L y≤M/(144/125):=by
   have wp:0<wScale L y:=lt_of_le_of_ne (iw y hy) (by
     intro e;change 116/100<M/wScale L y at hh;rw[←e,div_zero] at hh;norm_num at hh)
   have xr:0≤xScale M L y:=(div_pos mp wp).le
   have nz:sin (y/L)≠0:=fun e=>wp.ne' (by rw[wScale,e,mul_zero])
   have cone: |xScale M L y| *(L:ℝ)* |sin (y/L)|≤↑(r+1+1):=by
     have hs:=nonneg_of_mul_nonneg_right (show 0≤(L:ℝ)*sin (y/L) from wp.le) lp
     rw[abs_of_nonneg xr,abs_of_nonneg hs,mul_assoc]
     change (M/wScale L y)*wScale L y≤_
     rw[div_mul_cancel₀ _ wp.ne'];dsimp[M];push_cast;linarith
   have R:= (transformed_external (m:=r+1) high top w nz (abs_cos_le_one (y/L))
     (x:=xScale M L y) (by rw[abs_of_nonneg xr];linarith only[hh]) cone).2
   push_cast at R
   have mm:(r:ℝ)+1+1=M:=by dsimp[M];ring
   rw[mm] at R
   have b:= (lt_div_iff₀ wp).1 hh
   refine ⟨(le_div_iff₀ (sq_pos_of_pos mp)).mpr ?_,(le_div_iff₀ (by norm_num)).mpr ?_⟩
   · change (Bwin (xScale M L y)^2*modePoint (m:=r+1) L (y/L) w)*M^2≤16*(27/10^8)*D
     linarith only[R]
   · linarith only[b,wp]
 have cle:=cap_integral_le lp mp lm kp E ce (fun y hy=>by
   by_cases hh:xScale M L y≤116/100
   · exact (inner y hy hh).trans (by positivity)
   · obtain ⟨A,B⟩:=outer y hy (lt_of_not_ge hh)
     have s:=mul_le_mul_of_nonneg_left A (iw y hy)
     have t:=mul_le_mul_of_nonneg_right B kp
     have n:=mul_nonneg (iw y hy) (JP y)
     dsimp only[E];linarith only[s,t,n]) (fun y hy h=>by
       apply inner y hy
       by_contra! bad;obtain ⟨_,b⟩:=outer y hy bad
       rw[abs_of_nonneg (iw y hy)] at h;linarith only[b,h])
 dsimp only[E] at cle
 rw[intervalIntegral.integral_sub (gc.intervalIntegrable ..) ((continuous_const.mul jc).intervalIntegrable ..),
   intervalIntegral.integral_const_mul,mode_total (by omega)] at cle
 have eq:4*M^2*K=4*(16*(27/10^8)*D):=by dsimp[K];field_simp[mp.ne'] <;>ring
 rw[eq] at cle
 change _≤1051/1000*D
 linarith only[cle,d0]
#print axioms scalar_total
end
end SphericalDesigns.Mask.Tail
