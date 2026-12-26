import SphericalDesigns.UniformFrames
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Integral.DominatedConvergence
namespace SphericalDesigns.Construction.Sampling
noncomputable section
open Real Set MeasureTheory

/-- Integrating a lattice periodization over one shift recovers the entire
real-line integral, with the factor h kept explicit. -/
theorem integrate_periodization {h C:ℝ}(hh:0<h)(g:ℝ→ℝ)(gc:Continuous g)(gp:∀x,0≤g x)
    (gi:Integrable g)(fiber:∀τ:ℝ,(∑'j:ℤ,g (τ-h*j))=C):
    (∫y:ℝ,g y)=h*C:=by
  let G:ℝ→ℝ:=fun x=>g (h*x)
  have iG:Integrable G:=(integrable_comp_mul_left_iff g hh.ne').mpr gi
  have iGcont:Continuous G:=gc.comp (continuous_const.mul continuous_id)
  have HS:=iG.hasSum_intervalIntegral_comp_add_int
  have point (x:ℝ):(∑'j:ℤ,G (x+(j:ℝ)))=C:=by
    have e: (∑'j:ℤ,g (h*x-h*(-j:ℤ)))=∑'j:ℤ,g (h*x-h*j):=
      (Equiv.neg ℤ).tsum_eq (fun j:ℤ=>g (h*x-h*j))
    rw[←fiber (h*x),←e];apply tsum_congr;intro j
    dsimp[G];push_cast;congr 1;ring
  let μ:Measure ℝ:=volume.restrict (Ioc 0 1)
  let f:ℤ→ℝ→ℝ:=fun j x=>G (x+j)
  have ii (j:ℤ):Integrable (f j) μ:=by
    exact (((iGcont.comp (continuous_id.add continuous_const)).intervalIntegrable (μ:=volume) 0 1).1)
  have he (j:ℤ):(∫x,‖f j x‖ ∂μ)=(∫x in 0..1,G (x+j)):=by
    rw[intervalIntegral.integral_of_le zero_le_one];apply integral_congr_ae;apply Filter.Eventually.of_forall
    intro x; exact Real.norm_of_nonneg (gp _)
  have hsum:Summable (fun j:ℤ=>∫x,‖f j x‖ ∂μ):=by simpa only [he] using HS.summable
  have eq:=integral_tsum_of_summable_integral_norm ii hsum
  have raw:(∫x:ℝ,G x)=C:=by
    rw[←HS.tsum_eq]
    calc _=(∑'j:ℤ,∫x,f j x ∂μ):=by apply tsum_congr;intro j;exact intervalIntegral.integral_of_le zero_le_one
         _=∫x,(∑'j:ℤ,f j x) ∂μ:=eq
         _=∫x in (0:ℝ)..1,C:=by
            rw[intervalIntegral.integral_of_le zero_le_one]
            apply integral_congr_ae;apply Filter.Eventually.of_forall;intro x;exact point x
         _=C:=by simp
  dsimp[G] at raw;rw[Measure.integral_comp_mul_left,abs_of_pos (inv_pos.mpr hh),smul_eq_mul] at raw
  calc _=h*(h⁻¹*∫x:ℝ,g x):=by field_simp
       _=_:=by rw[raw]

lemma packet_continuous (a:ℝ){F:ℝ→ℂ}(hf:Continuous F):Continuous (packet a F):=by
  unfold packet; apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
  change Continuous (fun z:ℝ×ℝ=>F z.2*Complex.exp ((↑(z.2*z.1):ℂ)*Complex.I));fun_prop

lemma noalias_lattice {a:ℝ}(ha:0<a)(F:ℝ→ℂ)(hf:Continuous F)(hl:F (-a)=0)(hr:F a=0)
    (disj:∀x∈Icc 0 a,F x=0 ∨ F (x-a)=0) (τ:ℝ):
    samples a τ F=a*(∫y in -a..a,‖F y‖^2):=by
  rw[single_lattice_energy ha _ _ hf hl hr]
  apply congrArg (fun s:ℝ=>a*s)
  have fold:(∫x in 0..a,‖folded a τ F x‖^2)=∫x in 0..a,‖F x‖^2+‖F (x-a)‖^2:=by
    apply intervalIntegral.integral_congr
    intro x hx
    have o:=disj x (by simpa [uIcc_of_le ha.le] using hx)
    change ‖folded a τ F x‖^2 = _;rw[fold_norm];rcases o with h|h <;> simp[h, norm_mul,phase_norm]
  have h1:IntervalIntegrable (fun x=>‖F x‖^2) volume 0 a:=(hf.norm.pow 2).intervalIntegrable ..
  have h2:IntervalIntegrable (fun x=>‖F (x-a)‖^2) volume 0 a:=((hf.norm.pow 2).comp (continuous_id.sub continuous_const)).intervalIntegrable ..
  rw[fold,intervalIntegral.integral_add h1 h2, intervalIntegral.integral_comp_sub_right (fun x=>‖F x‖^2),zero_sub,sub_self,add_comm]
  exact intervalIntegral.integral_add_adjacent_intervals ((hf.norm.pow 2).intervalIntegrable ..) ((hf.norm.pow 2).intervalIntegrable ..)

/-- Plancherel for separated compact frequency packets, derived from the
circle's Fourier theorem and continuous averaging over shifts. The integrability
premise is ensured in the application by the fifth-order window tail bound. -/
theorem packet_plancherel {a:ℝ}(ha:0<a)(F:ℝ→ℂ)(hf:Continuous F)(hl:F (-a)=0)(hr:F a=0)
    (disj:∀x∈Icc 0 a,F x=0 ∨ F (x-a)=0)
    (integ:Integrable (fun y=>‖packet a F y‖^2)):
    (∫y:ℝ,‖packet a F y‖^2)=(2*π)*(∫y in -a..a,‖F y‖^2):=by
  have h:=integrate_periodization (h:=2*π/a) (by positivity) _ ((packet_continuous a hf).norm.pow 2)
    (by intro;positivity) integ (noalias_lattice ha F hf hl hr disj)
  rw[h];field_simp
end
end SphericalDesigns.Construction.Sampling
