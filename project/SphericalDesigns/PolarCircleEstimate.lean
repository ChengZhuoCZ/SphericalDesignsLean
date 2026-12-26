import SphericalDesigns.PolarDiscrepancyBound
import SphericalDesigns.PolarDefectHolomorphic
import Mathlib.Analysis.Complex.AbsMax
namespace SphericalDesigns.Construction.PolarSinc
open Complex Metric Set
noncomputable section
set_option maxHeartbeats 1200000
lemma d0_real{e:ℝ}(ep:0≤e)(eu:e≤1/950):99/100≤Real.cos (e/2):=by
 have v:=Real.one_sub_sq_div_two_le_cos (x:=e/2)
 nlinarith only[v,mul_nonneg (sub_nonneg.mpr eu) (show 0≤1/950+e by positivity)]
lemma cos_bound{u:ℂ}(uz:‖u‖≤9/5):‖Complex.cos (u/2)‖<3:=by
 apply (cos_exp_upper (u/2)).trans_lt
 have z:‖u/2‖≤1:=by rw[norm_div,Complex.norm_ofNat];linarith
 exact (Real.exp_le_exp.mpr z).trans_lt (lt_trans Real.exp_one_lt_d9 (by norm_num))
theorem dExt_on_circle{H e X:ℝ}(H0:7/5≤H)(H1:H≤149/100)(e0:0<e)(e1:e≤1/950)
 (x1:|X|≤3/2)(u:ℂ)(hu:‖u‖=9/5):‖dExt H e X u‖<25:=by
 have c:=cos_bound hu.le;have d:=d0_real e0.le e1;have dl:0<Real.cos (e/2):=by linarith
 have dc:Complex.cos ((e:ℂ)/2)=(Real.cos (e/2):ℂ):=by push_cast;rfl
 have dn:Complex.cos ((e:ℂ)/2)≠0:=by rw[dc];exact Complex.ofReal_ne_zero.mpr dl.ne'
 have en:‖(e:ℂ)‖=e:=by rw[Complex.norm_real,Real.norm_eq_abs,abs_of_pos e0]
 have neq:‖u‖≠‖(e:ℂ)‖:=by rw[hu,en];linarith
 have p:u+e≠0:=by intro h;have hz:=eq_neg_of_add_eq_zero_left h;apply neq;rw[hz,norm_neg]
 have m:u-e≠0:=by intro h;apply neq;rw[sub_eq_zero.mp h]
 have delta:3<‖(e:ℂ)^2-u^2‖:=by
   have q:=norm_sub_norm_le (u^2) ((e:ℂ)^2);rw[norm_sub_rev,norm_pow,norm_pow,hu,en] at q
   nlinarith only[q, mul_nonneg (sub_nonneg.mpr e1) (show 0≤1/950+e by positivity)]
 have A:‖aExt e u‖<1:=by
   rw[aExt_eq _ _ p m dn,dc,norm_div,norm_mul,norm_mul,Complex.norm_ofNat,Complex.norm_real,Real.norm_eq_abs,abs_of_pos dl]
   have dmax:=Real.cos_le_one (e/2)
   have ns:=norm_sub_le (Complex.cos (u/2)) ((Real.cos (e/2):ℝ):ℂ)
   rw[Complex.norm_real,Real.norm_eq_abs,abs_of_pos dl] at ns
   rw[div_lt_one (by positivity)]
   nlinarith only[c,dmax,ns, d,delta,mul_nonneg (sub_nonneg.mpr d) (show 0≤‖(e:ℂ)^2-u^2‖-3 by linarith)]
 have b:=bExt_estimate H e X u H0 H1 e0 e1 d x1 hu.le
 have prod:=mul_lt_mul'' c b (norm_nonneg _) (norm_nonneg _)
 unfold dExt;apply (norm_add_le _ _).trans_lt;rw[norm_mul];linarith
theorem whole_disk_control{H e X:ℝ}(H0:7/5≤H)(H1:H≤149/100)(e0:0<e)(e1:e≤1/950)
 (x1:|X|≤3/2)(d0:dExt H e X 0=0)(z:ℂ)(hz:‖z‖≤9/5):
 ‖quotient H e X z‖≤14:=by
 have holo:=quotient_holo (by linarith:H≥0) H1 e0.le e1 (X:ℂ)
 have hc:closedBall (0:ℂ) (9/5)⊆ball 0 (181/100):=by
   intro v hv;rw[mem_closedBall,dist_zero_right] at hv;rw[mem_ball,dist_zero_right];linarith
 apply Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball (holo.diffContOnCl_ball hc) _ (z:=z) _
 · intro v hv;rw[frontier_ball (0:ℂ) (by norm_num:(9/5:ℝ)≠0),mem_sphere,dist_zero_right] at hv
   have nz:v≠0:=fun a=>by rw[a,norm_zero] at hv;norm_num at hv
   rw[quotient_away nz d0,norm_div,hv]
   linarith only[dExt_on_circle H0 H1 e0 e1 x1 v hv]
 · rw[closure_ball (0:ℂ) (by norm_num: (9/5:ℝ)≠0),mem_closedBall,dist_zero_right];exact hz
#print axioms whole_disk_control
end
end SphericalDesigns.Construction.PolarSinc
