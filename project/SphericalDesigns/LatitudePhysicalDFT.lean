import SphericalDesigns.LatitudeKernelSummation
import SphericalDesigns.DiscreteFourier
import Mathlib.Analysis.Fourier.AddCircle
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1200000
local instance pos1:Fact (0<(1:ℝ)):=⟨zero_lt_one⟩
def rawK (s:Bool)(n:ℕ)(a x:ℝ):ℂ:=component s (kernelPair a x (source n))
lemma raw_eq (s:Bool)(n:ℕ)(a x:ℝ):rawK s n a x=(blend x:ℂ)*atJet s n a 0 x+((1-blend x:ℝ):ℂ)*atJet s n a 0 (x+1):=by
  rw[base_ident,base_ident];cases s <;>rfl
lemma raw_cont (s:Bool)(n:ℕ)(a:ℝ):Continuous (rawK s n a):=by
  simp_rw[funext (raw_eq s n a)]
  have b:=blend_smooth.continuous
  have z:=cont_jet (at_chain s n a) 0
  exact ((Complex.continuous_ofReal.comp b).mul z).add ((Complex.continuous_ofReal.comp (continuous_const.sub b)).mul (z.comp (continuous_id.add continuous_const)))
lemma ends_eq (s:Bool)(n:ℕ)(a:ℝ):rawK s n a (-(1/2))=rawK s n a (-(1/2)+1):=by
  simp only[raw_eq,blend_low (x:=-(1/2)) (by norm_num),blend_high (x:=-(1/2)+1) (by norm_num)];norm_num
/-- Circle lift repairs the nonperiodic analytical continuation away from the
physical frequency interval; at both endpoints the two formulas agree. -/
def circleK (s:Bool)(n:ℕ)(a:ℝ):C(AddCircle (1:ℝ),ℂ):=
  ⟨AddCircle.liftIoc 1 (-(1/2)) (rawK s n a), AddCircle.liftIoc_continuous (ends_eq s n a) (raw_cont s n a).continuousOn⟩
lemma circle_on {s:Bool}{n:ℕ}{a x:ℝ}(hx:x∈Icc (-(1/2):ℝ) (1/2)):
    circleK s n a (x:AddCircle (1:ℝ))=rawK s n a x:=by
  by_cases h:x= -(1/2)
  · subst x;rw[←AddCircle.coe_add_period 1 (-(1/2):ℝ),ends_eq s n a];exact AddCircle.liftIoc_coe_apply (f:=rawK s n a) (p:=(1:ℝ)) (a:=-(1/2)) (by constructor <;>norm_num)
  · exact AddCircle.liftIoc_coe_apply (f:=rawK s n a) (p:=(1:ℝ)) (a:=-(1/2)) ⟨lt_of_le_of_ne hx.1 (Ne.symm h),by linarith[hx.2]⟩
theorem fourier_ident (s:Bool)(n:ℕ)(a:ℝ)(k:ℤ):
   fourierCoeff (circleK s n a) k=actualCoefficient s n a (-k):=by
  rw[fourierCoeff_eq_intervalIntegral _ _ (-(1/2):ℝ),show -(1/2:ℝ)+1=1/2 by norm_num,one_div_one,one_smul]
  apply intervalIntegral.integral_congr;intro x hx;rw[Set.uIcc_of_le (by norm_num : (-(1/2):ℝ)≤1/2)] at hx
  change fourier (-k) (x:AddCircle (1:ℝ))*circleK s n a (x:AddCircle (1:ℝ))=rawK s n a x*phase (-k) x
  rw[circle_on hx,fourier_coe_apply,mul_comm];congr 1;unfold phase freq;congr 1;push_cast;ring
theorem evaluated_series (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))(x:ℝ):
   HasSum (fun j:ℤ=>actualCoefficient s n a (-j)*phase j x) (circleK s n a (x:AddCircle (1:ℝ))):=by
  have h:Summable (fourierCoeff (circleK s n a)):=by
    have base:Summable (actualCoefficient s n a):=(physical_l1 s n a0 a1 dd).1.of_norm
    exact (base.comp_injective (neg_injective (G:=ℤ))).congr (fun j=>(fourier_ident s n a j).symm)
  have z:=has_pointwise_sum_fourier_series_of_summable h (x:AddCircle (1:ℝ))
  convert z using 1;funext j;rw[fourier_ident,fourier_coe_apply,smul_eq_mul];congr 1;unfold phase freq;congr 1;push_cast;ring
def root (D:ℕ):ℂ:= Complex.exp (2*Real.pi*I/(D:ℂ))
lemma phase_samples (D j:ℕ)(k:ℤ): phase k (j/D)=(root D^k)^j:=by
  unfold phase freq root;rw[←Complex.exp_int_mul,←Complex.exp_nat_mul];congr 1;push_cast;ring
def dft (s:Bool)(n:ℕ)(a:ℝ)(D:ℕ)(k:ℤ):ℂ:=(D:ℂ)⁻¹*∑j∈range D,circleK s n a ((j/D:ℝ):AddCircle (1:ℝ))*(root D^(-k))^j
/-- Exact D-point sampling identity for the physical K_b and not an arbitrary
summable sequence. k is the standard-sign Fourier index; the stored coeff
uses the opposite sign, making the literal term c_{-j} below expected. -/
theorem actual_dft_alias (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))(D:ℕ)(dp:0<D)(k:ℤ):
    HasSum (fun j:ℤ=>if (D:ℤ)∣(j-k) then actualCoefficient s n a (-j) else 0) (dft s n a D k):=by
  apply sampled_coefficients D dp (root D) (Complex.isPrimitiveRoot_exp D dp.ne')
  intro j _;simpa only[phase_samples] using evaluated_series s n a0 a1 dd ((j:ℝ)/D)
end
end SphericalDesigns.Construction.Latitude.Kernel
