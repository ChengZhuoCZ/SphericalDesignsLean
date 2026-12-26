import SphericalDesigns.LatitudeBeta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
namespace SphericalDesigns.Construction.Latitude.Beta
open Real Finset MeasureTheory Set
noncomputable section
set_option maxHeartbeats 1800000

def coef (j i:ℕ):ℚ:=16224936*(-1:ℚ)^i*(Nat.choose 11 i)*((11+i).descFactorial j)
def e (j i:ℕ):ℕ:=11+i-j
def jet (j:ℕ)(x:ℝ):ℝ:=∑i∈range 12,(coef j i:ℝ)*x^(e j i)
def squareNorm (j:ℕ):ℚ:=∑i∈range 12,∑k∈range 12,(coef j i)*(coef j k)/(e j i+e j k+1:ℚ)
lemma zero_eq (x:ℝ):jet 0 x=betaDensity x:=by
  unfold betaDensity;rw[show 1-x=(-x)+1 by ring,add_pow,Finset.mul_sum]
  unfold jet;apply sum_congr rfl;intro i _
  unfold coef e;push_cast;simp only[Nat.descFactorial_zero,Nat.cast_one,mul_one,Nat.sub_zero,one_pow,pow_add]
  rw[show -x=(-1:ℝ)*x by ring,mul_pow];ring

lemma jet_diff (j:ℕ)(x:ℝ):HasDerivAt (jet j) (jet (j+1) x) x:=by
  unfold jet;apply HasDerivAt.fun_sum;intro i _
  have h:=(((hasDerivAt_id x).pow (e j i)).const_mul (coef j i:ℝ))
  convert h using 1
  simp only[id_eq,mul_one];unfold coef e
  rw[Nat.descFactorial_succ,Nat.sub_add_eq];push_cast;ring

theorem true_jet (j:ℕ):iteratedDeriv j betaDensity=jet j:=by
  induction j with
  | zero=> ext x;simpa using (zero_eq x).symm
  | succ j ih=>rw[iteratedDeriv_succ,ih];exact funext (fun x=>(jet_diff j x).deriv)
@[fun_prop] lemma jet_cont (j:ℕ):Continuous (jet j):=Differentiable.continuous (f:=jet j) (fun x=>(jet_diff j x).differentiableAt)

lemma true_square (j:ℕ):(∫x in (0:ℝ)..1,jet j x^2)=(squareNorm j:ℝ):=by
  have eq (x:ℝ):jet j x^2=∑i∈range 12,∑k∈range 12,((coef j i:ℝ)*(coef j k:ℝ))*x^(e j i+e j k):=by
    unfold jet;rw[pow_two,Finset.sum_mul];apply sum_congr rfl;intro i _
    rw[Finset.mul_sum];apply sum_congr rfl;intro k _;rw[pow_add];ring
  simp_rw[eq]
  rw[intervalIntegral.integral_finset_sum (fun i hi=>(show Continuous (fun x:ℝ=> ∑k∈range 12,((coef j i:ℝ)*(coef j k:ℝ))*x^(e j i+e j k)) by fun_prop).intervalIntegrable ..)]
  unfold squareNorm;push_cast;apply sum_congr rfl;intro i _
  rw[intervalIntegral.integral_finset_sum (fun k hk=>(show Continuous (fun x:ℝ=> ((coef j i:ℝ)*(coef j k:ℝ))*x^(e j i+e j k)) by fun_prop).intervalIntegrable ..)]
  apply sum_congr rfl;intro k _;rw[intervalIntegral.integral_const_mul,integral_pow]
  simp only[one_pow,zero_pow (Nat.succ_ne_zero _),sub_zero,Nat.cast_add];ring

/-- Exact L² bound implies an L¹ bound. This proof integrates the elementary
inequality 2c|f| ≤ c²+f² and does not guess a floating-point norm. -/
theorem abs_integral (j:ℕ){c:ℝ}(cp:0<c)(bound:(squareNorm j:ℝ)≤c^2):
    (∫x in (0:ℝ)..1,|jet j x|)≤c:=by
  have ev (u:ℝ):2*c*|jet j u|≤c^2+(jet j u)^2:=by nlinarith only[sq_nonneg (|jet j u|-c),sq_abs (jet j u)]
  have h:=intervalIntegral.integral_mono_on (μ:=volume) (a:=(0:ℝ)) (b:=1) (by norm_num)
    (Continuous.intervalIntegrable (show Continuous (fun x:ℝ=>2*c*|jet j x|) by fun_prop) ..)
    (Continuous.intervalIntegrable (show Continuous (fun x:ℝ=>c^2+(jet j x)^2) by fun_prop) ..)
    (fun x _=>ev x)
  rw[intervalIntegral.integral_const_mul, intervalIntegral.integral_add
    (continuous_const.intervalIntegrable ..) (Continuous.intervalIntegrable (show Continuous (fun x:ℝ=>(jet j x)^2) by fun_prop) ..),
    true_square,intervalIntegral.integral_const] at h
  simp only[sub_zero,one_smul] at h
  by_contra! nope;have strict:=mul_lt_mul_of_pos_left nope cp;nlinarith only[h,bound,strict]

end
end SphericalDesigns.Construction.Latitude.Beta
