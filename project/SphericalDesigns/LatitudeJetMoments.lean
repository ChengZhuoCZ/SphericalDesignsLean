import SphericalDesigns.LatitudeMomentCells
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1600000
/-- Real and imaginary parts prior to multiplication by i^r in a
parameter derivative of the true beta characteristic. -/
def jetMoment (s:Bool)(r:ℕ)(v:ℝ):ℝ:=
 ∫x in -D..D,dens x*x^r*BoxFFT.Param.tf s (v*x)
def signRot (s:Bool)(j:ℕ):ℝ:=
 if s then (BoxFFT.Param.angleTerms j 0).1 else (BoxFFT.Param.angleTerms j 0).2
def jetApprox (s:Bool)(r n:ℕ)(v:ℝ):ℝ:=
 ∑j∈range (n+1), (v^j/(j.factorial:ℝ)*signRot s j)*(momentQ (r+j):ℝ)
lemma tf_ct (s:Bool):Continuous (BoxFFT.Param.tf s):=by cases s <;>simp [BoxFFT.Param.tf,Real.continuous_cos,Real.continuous_sin]
theorem jetMoment_error (s:Bool)(r n:ℕ)(v:ℝ):
 |jetMoment s r v-jetApprox s r n v|≤D^r*((|v| * D)^(n+1)/((n+1).factorial:ℝ)):=by
 let a:=fun j:ℕ=>(v^j/(j.factorial:ℝ))*signRot s j
 let p:=fun x:ℝ=>∑j∈range (n+1),a j*x^j
 have pol(x:ℝ):BoxFFT.Param.trigPoly s n (0*x) (v*x)=p x:=by
  unfold p BoxFFT.Param.trigPoly;apply sum_congr rfl;intro j _
  simp only[a,signRot,zero_mul,mul_pow];ring
 have pt(x:ℝ):|BoxFFT.Param.tf s (v*x)-p x|≤|v*x|^(n+1)/((n+1).factorial:ℝ):=by
  have h:=BoxFFT.Param.source_series s n 0 x v;rw[pol] at h;simpa only[zero_add] using h
 have form:(∫x in -D..D,dens x*x^r*p x)=jetApprox s r n v:=by
  rw[show (fun x:ℝ=>dens x*x^r*p x)=fun x=>∑j∈range (n+1),a j*(dens x*x^(r+j)) by
      funext x;unfold p;rw[mul_sum];apply sum_congr rfl;intro j hj;rw[pow_add];ring]
  rw[intervalIntegral.integral_finset_sum];unfold jetApprox;apply sum_congr rfl;intro j _
  · rw[intervalIntegral.integral_const_mul];change _*mom (r+j)=_;rw[valueQ]
  · intro j _;exact (show Continuous (fun x:ℝ=>a j*(dens x*x^(r+j))) by unfold dens;fun_prop).intervalIntegrable ..
 let R:ℝ:= D^r*((|v| * D)^(n+1)/((n+1).factorial:ℝ))
 have dm:(∫x in -D..D,dens x*R)=R:=by
  rw[intervalIntegral.integral_mul_const];have h:=mom_zero;simp only[mom,pow_zero,mul_one] at h;rw[h,one_mul]
 have pc:Continuous p:=continuous_finset_sum _ fun j _=>continuous_const.mul (continuous_id.pow _)
 have q:Continuous (fun x:ℝ=>dens x*x^r):=dens_ct.mul (continuous_id.pow _)
 have f:(Continuous (fun x:ℝ=>BoxFFT.Param.tf s (v*x))):=(tf_ct s).comp (continuous_const.mul continuous_id)
 rw[←form];unfold jetMoment
 rw[←intervalIntegral.integral_sub ((q.mul f).intervalIntegrable ..) ((q.mul pc).intervalIntegrable ..)]
 rw[←Real.norm_eq_abs];change _≤R;rw[←dm]
 apply intervalIntegral.norm_integral_le_of_norm_le (by linarith[dpos]) _ ((dens_ct.mul continuous_const).intervalIntegrable ..)
 apply Filter.Eventually.of_forall;intro x hx
 have hx':x∈Set.Icc (-D) D:=⟨hx.1.le,hx.2⟩
 have bx:|x|≤D:=abs_le.mpr hx'
 rw[←mul_sub,Real.norm_eq_abs,abs_mul,abs_mul,abs_of_nonneg (dens_pos hx'),abs_pow,mul_assoc]
 apply mul_le_mul_of_nonneg_left _ (dens_pos hx')
 unfold R
 apply mul_le_mul (pow_le_pow_left₀ (abs_nonneg x) bx _) _ (abs_nonneg _) (pow_nonneg dpos.le _)
 apply (pt x).trans;rw[abs_mul];gcongr
#print axioms jetMoment_error
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
