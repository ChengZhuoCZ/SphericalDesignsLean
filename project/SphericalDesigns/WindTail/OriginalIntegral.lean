import SphericalDesigns.WindTail.ScalarContinuous
import SphericalDesigns.WindTail.PhysicalLower
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Sample Coefficients SphericalDesigns.Polar SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1700000
def ramp(T y:ℝ):ℝ:=max 0 (min 1 ((min y (T-y)-680)/8))
lemma ramp_region {m L y:ℝ}(mp:310≤m)(lp:0<L)(h:0≤y)(hi:y≤π*L)
 (w:0<wScale L y)(x:xScale m L y≤45/100):ramp (π*L) y=1:=by
 have X: m≤45/100*wScale L y:=(div_le_iff₀ w).mp x
 have A:=absolute_weight_lip lp y 0
 have B:=absolute_weight_lip lp y (π*L)
 have pole:wScale L (π*L)=0:=by rw[wScale,mul_div_cancel_right₀ _ lp.ne',sin_pi,mul_zero]
 have z:wScale L 0=0:=by simp[wScale]
 rw[z,abs_zero,zero_add,sub_zero,abs_of_nonneg h,abs_of_pos w] at A
 rw[pole,abs_zero,zero_add,abs_of_pos w,abs_of_nonpos (sub_nonpos.mpr hi)] at B
 have hm:688≤min y (π*L-y):=le_min (by linarith only[X,mp,A]) (by linarith only[X,mp,B])
 unfold ramp;rw[min_eq_left (by linarith only[hm]),max_eq_right (by norm_num)]
theorem continuous_source {r k L:ℕ}(top:r+2+k<L)(high:310≤r+2)(w:Fin (k+1)→ℂ):
 let M:ℝ:=r+2;let f:=nativePsi (r+2) k L w;let T:=π*L;let D:=nativeEnergy (r+1) k w
 (94/100)*(1-4*(27/10^8))*D≤
 (∫z in (0:ℝ)..T,physicalFour M L f z)+
 (∫z in (0:ℝ)..T,ramp T z*wScale L z*gDensity r k L w z):=by
 let M:ℝ:=r+2;let T:ℝ:=π*L;let f:=nativePsi (r+2) k L w;let D:=nativeEnergy (r+1) k w
 let F:=modeDensity r k L w;let G:=gDensity r k L w;let W:=wScale L;let H:=physicalFour M L f
 let K:ℝ:=94/100*(27/10^8)*D/M^2
 let E:=fun z=>94/100*(W z*F z)-H z-ramp T z*W z*G z
 have mp:310≤M:=by dsimp[M];exact_mod_cast high
 have mp0:0<M:=by linarith only[mp]
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have ml:M≤L:=by dsimp[M];exact_mod_cast (by omega:r+2≤L)
 have D0:0≤D:=enPos ..
 have K0:0≤K:=by dsimp[K];positivity
 have Wc:Continuous W:=by change Continuous (wScale L);unfold wScale;fun_prop
 have rc:Continuous (ramp T):=by unfold ramp;fun_prop
 have fc:=Wc.mul (mode_cont r k L w)
 have hc:=four_cont top high w
 have gc:Continuous (fun z=>ramp T z*W z*G z):=(rc.mul Wc).mul (g_cont top high w)
 have Ec:Continuous E:=((continuous_const.mul fc).sub hc).sub gc
 have wp(z:ℝ)(hz:z∈Icc 0 T):0≤W z:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg hz.1 lp.le) ((div_le_iff₀ lp).mpr hz.2))
 have fn(z:ℝ):0≤F z:=by dsimp[F,modeDensity];rw[←norm_mode];positivity
 have H0(z:ℝ):0≤H z:=by dsimp[H,physicalFour];positivity
 have G0(z:ℝ):0≤G z:=mul_nonneg (sq_nonneg _) (fn z)
 have gg(z:ℝ)(hz:z∈Icc 0 T):0≤ramp T z*W z*G z:=mul_nonneg (mul_nonneg (le_max_left ..) (wp z hz)) (G0 z)
 have small(z:ℝ)(hz:z∈Icc 0 T)(cut:xScale M L z≤116/100):E z≤0:=by
   rcases (wp z hz).eq_or_lt with Z|Z
   · dsimp only[E];rw[←Z];linarith only[H0 z]
   have m':((r+1:ℕ):ℝ)+1=M:=by push_cast;dsimp[M];ring
   have Q:=positive_ordinate (m:=r+1) high top w Z (by rw[m'];exact cut)
   dsimp only at Q
   rw[m'] at Q
   change 94/100*W z*F z≤H z+extra (xScale M L z)*(W z*F z) at Q
   dsimp only[E]
   by_cases core:xScale M L z≤45/100
   · rw[ramp_region mp lp hz.1 hz.2 Z core,one_mul]
     rw[extra,if_pos core] at Q
     change 94/100*(W z*F z)-H z-W z*(Bwin (xScale M L z)^2*F z)≤0
     linarith only[Q]
   · rw[extra,if_neg core,zero_mul,add_zero] at Q;linarith only[Q,gg z hz]
 have large(z:ℝ)(hz:z∈Icc 0 T)(cut:116/100<xScale M L z):W z≤M/(144/125) ∧ E z≤W z*K:=by
   have Wp:0<W z:=lt_of_le_of_ne (wp z hz) (by intro e;change 116/100<M/W z at cut;rw[←e,div_zero] at cut;norm_num at cut)
   have Q:116/100*W z<M:=(lt_div_iff₀ Wp).mp cut
   have W1:W z≤M/(144/125):=(le_div_iff₀ (by norm_num)).mpr (by linarith only[Q,Wp])
   have nz:sin (z/L)≠0:=fun h=>Wp.ne' (by dsimp[W,wScale];rw[h,mul_zero])
   have sp:0≤sin (z/L):=nonneg_of_mul_nonneg_right (wp z hz) lp
   have cone:287/250*L*|sin (z/L)|≤↑(r+1+1):=by
    rw[abs_of_nonneg sp];push_cast
    change 116/100*((L:ℝ)*sin (z/L))< (r:ℝ)+2 at Q
    linarith only[Q,show 0≤(L:ℝ)*sin (z/L) from Wp.le]
   have raw:=actual_near high top w nz cone
   change _*F z≤27/10^8*D at raw
   have m' : ((r+1+1:ℕ):ℝ)=M:=by dsimp[M];push_cast;ring
   rw[m'] at raw
   have B:94/100*F z≤K:=by apply (le_div_iff₀ (sq_pos_of_pos mp0)).mpr;linarith only[raw]
   have W2:=mul_le_mul_of_nonneg_left B Wp.le
   dsimp only[E];exact ⟨W1,by linarith only[W2,gg z hz,H0 z]⟩
 have cost:=cap_integral_le lp mp0 ml K0 E Ec (fun z hz=>by
  by_cases H:xScale M L z≤116/100
  · exact (small z hz H).trans (by positivity)
  · obtain ⟨B,P⟩:=large z hz (lt_of_not_ge H);exact P.trans ((mul_le_mul_of_nonneg_right B K0).trans_eq (by ring))) (fun z hz out=>by
   apply small z hz;by_contra! cut;obtain ⟨U,_⟩:=large z hz cut
   rw[abs_of_nonneg (wp z hz)] at out;exact (not_le_of_gt out) U)
 dsimp only[E] at cost
 rw[intervalIntegral.integral_sub (((continuous_const.mul fc).sub hc).intervalIntegrable ..) (gc.intervalIntegrable ..),
  intervalIntegral.integral_sub ((continuous_const.mul fc).intervalIntegrable ..) (hc.intervalIntegrable ..),intervalIntegral.integral_const_mul,
  mode_total (by omega)] at cost
 have exactK:4*M^2*K=4*(94/100*(27/10^8)*D):=by dsimp[K];field_simp[mp0.ne'] <;>ring
 rw[exactK] at cost
 dsimp only;change 94/100*(1-4*(27/10^8))*D≤_
 linarith only[cost]
#print axioms continuous_source
end
end SphericalDesigns.Mask.Tail
