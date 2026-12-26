import SphericalDesigns.UniformSampling
import Mathlib.Analysis.Fourier.AddCircle
namespace SphericalDesigns.Construction.Sampling
noncomputable section
open Real Set MeasureTheory Filter
open scoped ComplexConjugate

def phase (x:ℝ):ℂ:=Complex.exp ((x:ℂ)*Complex.I)
lemma phase_add (x y:ℝ):phase (x+y)=phase x*phase y:=by simp [phase,add_mul,Complex.exp_add]
lemma phase_norm (x:ℝ):‖phase x‖=1:=Complex.norm_exp_ofReal_mul_I _
lemma phase_cis (x:ℝ):phase x=cis x:=by
  rw[phase,Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin];apply Complex.ext <;> simp [cis,Complex.cos_ofReal_re,Complex.sin_ofReal_re]
lemma phase_int (j:ℤ):phase (j*(2*Real.pi))=1:=by
  unfold phase;push_cast;rw[mul_assoc,Complex.exp_int_mul_two_pi_mul_I]

/-- Splitting a frequency interval into two adjacent translates is an identity for
the inverse Fourier integral, not an independent hypothesis about sample values. -/
def osc (F:ℝ→ℂ)(y x:ℝ):ℂ:=F x*phase (x*y)
def packet (a:ℝ)(F:ℝ→ℂ)(y:ℝ):ℂ:=∫ x in -a..a,osc F y x
def folded (a τ:ℝ)(F:ℝ→ℂ)(x:ℝ):ℂ:=osc F τ x+osc F τ (x-a)

lemma osc_cont {F:ℝ→ℂ}(hf:Continuous F)(y:ℝ):Continuous (osc F y):=by unfold osc phase;fun_prop
lemma folded_cont {F:ℝ→ℂ}(hf:Continuous F)(a τ:ℝ):Continuous (folded a τ F):=
  (osc_cont hf τ).add ((osc_cont hf τ).comp (continuous_id.sub continuous_const))
lemma fold_integral (a y:ℝ)(F:ℝ→ℂ)(hf:Continuous F):
    packet a F y=∫x in 0..a,folded a y F x:=by
  unfold folded
  have h1:IntervalIntegrable (fun x=> osc F y x) volume 0 a:=(osc_cont hf y).intervalIntegrable ..
  have h2:IntervalIntegrable (fun x=> osc F y (x-a)) volume 0 a:=((osc_cont hf y).comp (continuous_id.sub continuous_const)).intervalIntegrable ..
  rw [intervalIntegral.integral_add h1 h2,
    intervalIntegral.integral_comp_sub_right,zero_sub,sub_self,add_comm]
  exact (intervalIntegral.integral_add_adjacent_intervals ((osc_cont hf y).intervalIntegrable ..)
      ((osc_cont hf y).intervalIntegrable ..)).symm

lemma phase_lattice {a:ℝ}(ha:0<a)(x:ℝ)(j:ℤ):
    phase ((x-a)*(-(2*π/a*j)))=phase (x*(-(2*π/a*j))):=by
  rw[show (x-a)*(-(2*π/a*j))=x*(-(2*π/a*j))+j*(2*π) by field_simp;ring,
    phase_add,phase_int,mul_one]

lemma shift_folding {a:ℝ}(ha:0<a)(τ x:ℝ)(j:ℤ)(F:ℝ→ℂ):
    folded a (τ-2*π/a*j) F x=phase (x*(-(2*π/a*j)))*folded a τ F x:=by
  unfold folded osc
  simp only [sub_eq_add_neg,mul_add,phase_add]
  rw[show (x+-a)=x-a by ring,phase_lattice ha]
  ring

lemma phase_fourier {a:ℝ}(ha:0<a)(x:ℝ)(j:ℤ):
    phase (x*(-(2*π/a*j)))=fourier (-j) (x:AddCircle a):=by
  rw[phase,fourier_coe_apply]
  congr 1;push_cast;ring

/-- Fourier-series labels on the folded frequency torus are genuine real-line
packet samples at all physical sites indexed by -j; the integral normalization
is recorded explicitly. -/
theorem coefficient_sample {a:ℝ}(ha:0<a)(F:ℝ→ℂ)(hf:Continuous F)(τ:ℝ)(j:ℤ):
    fourierCoeffOn ha (folded a τ F) j = (1/a:ℝ) • (packet a F (τ-2*π/a*j)):=by
  rw[fourierCoeffOn_eq_integral,sub_zero,fold_integral _ _ _ hf]
  apply congrArg (fun z:ℂ=>(1/a:ℝ) • z)
  apply intervalIntegral.integral_congr
  intro x _
  rw[shift_folding ha,phase_fourier ha]
  rfl

/-- Scalar interval Parseval with its true 1/a measure normalization,
for continuous data matching at the period endpoints. -/
theorem interval_parseval {a:ℝ}(ha:0<a)(f:ℝ→ℂ)(hf:Continuous f)(hper:f 0=f a):
    (∑' j:ℤ,‖fourierCoeffOn ha f j‖^2)=(1/a)*(∫x in 0..a,‖f x‖^2):=by
  letI :Fact (0<a):=⟨ha⟩
  let g:C(AddCircle a,ℂ):=⟨AddCircle.liftIoc a 0 f,AddCircle.liftIoc_zero_continuous hper hf.continuousOn⟩
  let G:=ContinuousMap.toLp (E:=ℂ) 2 AddCircle.haarAddCircle ℂ g
  have ec (j:ℤ):fourierCoeff G j=fourierCoeffOn ha f j:=by
    rw[fourierCoeff_toLp]
    simpa [g,zero_add] using fourierCoeff_liftIoc_eq (T:=a) (a:=0) f j
  simp_rw[←ec]
  rw[tsum_sq_fourierCoeff]
  have ea : (fun z:AddCircle a=>‖G z‖^2)=ᵐ[AddCircle.haarAddCircle] fun z=>‖g z‖^2:=by
    filter_upwards[ContinuousMap.coeFn_toLp (E:=ℂ) (p:=2) (𝕜:=ℂ) AddCircle.haarAddCircle g] with z hz
    rw[show G z=g z from hz]
  rw[integral_congr_ae ea]
  have hmain:=AddCircle.intervalIntegral_preimage a 0 (fun z:AddCircle a=>‖g z‖^2)
  rw[zero_add,AddCircle.volume_eq_smul_haarAddCircle,integral_smul_measure,
    ENNReal.toReal_ofReal ha.le] at hmain
  have hval:(∫x in 0..a,‖g (x:AddCircle a)‖^2)=∫x in 0..a,‖f x‖^2:=by
    apply intervalIntegral.integral_congr_ae
    apply Filter.Eventually.of_forall
    intro x hx
    change ‖(AddCircle.liftIoc a 0 f) x‖^2=_
    rw[AddCircle.liftIoc_coe_apply]
    simpa [uIoc_of_le ha.le] using hx
  rw[hval] at hmain
  rw[hmain,smul_eq_mul];field_simp

end
end SphericalDesigns.Construction.Sampling
