import SphericalDesigns.LatitudeJetMoments
import SphericalDesigns.LatitudeParameterDerivative
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset MeasureTheory Filter
noncomputable section
set_option maxHeartbeats 1600000
def bint (r:ℕ)(ω x:ℝ):ℂ:=(dens x:ℂ)*P r 0 ω x
def Bjet (r:ℕ)(ω:ℝ):ℂ:=∫x in -D..D,bint r ω x
lemma bc(r:ℕ)(ω:ℝ):Continuous (bint r ω):=(continuous_ofReal.comp dens_ct).mul (p_cont ..)
lemma exact_bound(r:ℕ)(ω x:ℝ):‖bint r ω x‖=|dens x| * |x|^r:=by
 unfold bint;rw[norm_mul,p_norm,sub_zero,Complex.norm_real,Real.norm_eq_abs]
theorem Bjet_step(r:ℕ)(ω:ℝ):HasDerivAt (Bjet r) (Bjet (r+1) ω) ω:=by
 apply (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (F:=bint r)
   (F':=bint (r+1)) (bound:=fun x=>|dens x| * |x|^(r+1)) (ε:=(1:ℝ)) (by norm_num) ?_ ?_ ?_ ?_ ?_ ?_).2
 · exact Filter.Eventually.of_forall fun _=>(bc ..).aestronglyMeasurable
 · exact (bc ..).intervalIntegrable ..
 · exact (bc ..).aestronglyMeasurable
 · exact Filter.Eventually.of_forall fun x _ t _=>(exact_bound ..).le
 · exact (show Continuous (fun x:ℝ=>|dens x| * |x|^(r+1)) from dens_ct.abs.mul (continuous_abs.pow _)).intervalIntegrable ..
 · exact Filter.Eventually.of_forall fun x _ t _=>(p_diff _ _ _ _).const_mul _
theorem true_beta_jet(r:ℕ):iteratedDeriv r bchar=Bjet r:=by
 induction r with
 |zero=>rw[iteratedDeriv_zero];funext ω;rw[compact_char];simp only[Bjet,bint,P,pow_zero,one_mul,sub_zero]
 |succ r ih=>rw[iteratedDeriv_succ,ih];funext ω;exact (Bjet_step r ω).deriv
lemma calc_jet(r:ℕ)(ω:ℝ):Bjet r ω=
 I^r*((jetMoment false r ω:ℂ)+(jetMoment true r ω:ℂ)*I):=by
 let C:=fun x:ℝ=>dens x*x^r*Real.cos (ω*x)
 let S:=fun x:ℝ=>dens x*x^r*Real.sin (ω*x)
 have replace(x:ℝ):bint r ω x=I^r*((C x:ℂ)+(S x:ℂ)*I):=by
  unfold bint P W C S;simp only[sub_zero]
  rw[show (ω:ℂ)*I*x=((ω*x:ℝ):ℂ)*I by push_cast;ring,Complex.exp_mul_I,mul_pow]
  push_cast;ring
 have c:Continuous C:=by unfold C dens;fun_prop
 have s:Continuous S:=by unfold S dens;fun_prop
 unfold Bjet;simp_rw[replace];rw[intervalIntegral.integral_const_mul,intervalIntegral.integral_add]
 · rw[intervalIntegral.integral_mul_const,intervalIntegral.integral_ofReal,intervalIntegral.integral_ofReal];rfl
 · exact (show Continuous (fun x:ℝ=>(C x:ℂ)) from continuous_ofReal.comp c).intervalIntegrable ..
 · exact (show Continuous (fun x:ℝ=>(S x:ℂ)*I) from (continuous_ofReal.comp s).mul continuous_const).intervalIntegrable ..
theorem fourier_beta_derivative(r:ℕ)(ω:ℝ):
 iteratedDeriv r bchar ω=I^r*((jetMoment false r ω:ℂ)+(jetMoment true r ω:ℂ)*I):=by rw[true_beta_jet,calc_jet]
#print axioms fourier_beta_derivative
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
