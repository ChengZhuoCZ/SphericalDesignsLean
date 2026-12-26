import SphericalDesigns.Bessel.Transform
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-! Differentiation on each finite frequency interval. The jet has
frequency variable z raised to the derivative order. The sign is kept
separate from the corresponding sine or cosine. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset Set MeasureTheory MeridianFourier
open scoped Interval
noncomputable section
set_option maxHeartbeats 1100000

def signAt (m : ℕ) : ℝ := if sineParity m then 1 else -1

lemma sign_norm (m : ℕ) : |signAt m| = 1 := by unfold signAt; split <;> simp

lemma basic_wave (m : ℕ) (u : ℝ) :
    HasDerivAt (wave (sineParity m)) (signAt m * wave (sineParity (m+1)) u) u := by
  rw [sineParity,signAt]
  cases sineParity m
  · simpa [wave] using hasDerivAt_cos u
  · simpa [wave] using hasDerivAt_sin u

def test (m p : ℕ) (x z : ℝ) : ℝ :=
  z^p * wave (sineParity (m+p)) (B*x*z)

lemma test_cont (m p : ℕ) (x : ℝ) : Continuous (test m p x) := by
  unfold test
  fun_prop

lemma test_abs (m p : ℕ) (x z : ℝ) : |test m p x z| ≤ |z|^p := by
  rw [test,abs_mul,abs_pow]
  apply mul_le_of_le_one_right (by positivity)
  cases sineParity (m+p)
  · exact abs_cos_le_one _
  · exact abs_sin_le_one _

lemma test_diff (m p : ℕ) (x z : ℝ) : HasDerivAt (fun u => test m p u z)
    (B*signAt (m+p)*test m (p+1) x z) x := by
  have h := ((basic_wave (m+p) (B*x*z)).comp x
      (((hasDerivAt_id' x).const_mul B).mul_const z)).const_mul (z^p)
  unfold test
  convert h using 1
  simp only [Nat.add_assoc,pow_succ]
  ring

def jet (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (m p : ℕ) (x : ℝ) : ℝ :=
  moment d L A (test m p x)

theorem integral_chain (m p : ℕ) (f : ℝ → ℝ) (c : Continuous f) (a b x : ℝ) :
    HasDerivAt (fun u => ∫ z in a..b, f z*test m p u z)
      (B*signAt (m+p) * ∫ z in a..b, f z*test m (p+1) x z) x := by
  let F := fun u z => f z*test m p u z
  let F' := fun u z => B*signAt (m+p)*(f z*test m (p+1) u z)
  let bound := fun z => B*(|f z| * |z|^(p+1))
  have hf (u) : Continuous (F u) := c.mul (test_cont ..)
  have hd (u) : Continuous (F' u) := continuous_const.mul (c.mul (test_cont ..))
  have hb (z u : ℝ) : ‖F' u z‖ ≤ bound z := by
    simp only [F',bound,Real.norm_eq_abs,abs_mul,sign_norm,abs_of_pos B_pos,mul_one]
    exact mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (test_abs ..) (abs_nonneg _)) B_pos.le
  have h (z u : ℝ) : HasDerivAt (fun x => F x z) (F' u z) u := by
    convert (test_diff m p u z).const_mul (f z) using 1
    dsimp only [F']
    ring
  rw [← intervalIntegral.integral_const_mul]
  exact (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ:=volume)
    (a:=a) (b:=b) (F:=F) (F':=F') (x₀:=x) (bound:=bound) (by norm_num : (0:ℝ) < 1)
    (Filter.Eventually.of_forall (fun u => (hf u).aestronglyMeasurable))
    ((hf x).intervalIntegrable ..) (hd x).aestronglyMeasurable
    (Filter.Eventually.of_forall (fun z _ u _ => hb z u))
    ((continuous_const.mul (c.abs.mul (continuous_abs.pow (p+1)))).intervalIntegrable ..)
    (Filter.Eventually.of_forall (fun z _ u _ => h z u))).2

lemma band_diff (m p : ℕ) (d : ℝ) (j : ℕ) (x : ℝ) :
    HasDerivAt (fun u => band d j (test m p u)) (B*signAt (m+p)*band d j (test m (p+1) x)) x := by
  simpa only [one_mul,band] using
    integral_chain m p (fun _ => 1) continuous_const (((j:ℝ)-1)*d) (((j:ℝ)+1)*d) x

lemma jet_diff (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (m p : ℕ) (x : ℝ) :
    HasDerivAt (jet d L A m p) (B*signAt (m+p)*jet d L A m (p+1) x) x := by
  have h := HasDerivAt.fun_sum (u:=range L) (fun j _ =>
    ((band_diff m p d j x).div_const (2*d)).const_mul (A j))
  convert h using 1
  simp only [jet,moment,mul_sum]
  apply sum_congr rfl
  intro j _
  ring

def signProd (m p : ℕ) : ℝ := ∏ j ∈ range p, signAt (m+j)

lemma signProd_norm (m p : ℕ) : |signProd m p| = 1 := by
  simp [signProd,Finset.abs_prod,sign_norm]

def realJet (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (m p : ℕ) (x : ℝ) :=
  B^p * signProd m p * jet d L A m p x

lemma realJet_diff (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (m p : ℕ) (x : ℝ) :
    HasDerivAt (realJet d L A m p) (realJet d L A m (p+1) x) x := by
  convert (jet_diff d L A m p x).const_mul (B^p * signProd m p) using 1
  simp only [realJet,signProd,prod_range_succ,pow_succ]
  ring

variable {m L n k : ℕ} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}

lemma Spectrum.jet_eq (h : Spectrum m L n v s A) (p : ℕ) :
    iteratedDeriv p (Low.G m L n v s) = realJet (gap L n) L A m p := by
  induction p with
  | zero =>
    funext x
    simp only [iteratedDeriv_zero,realJet,pow_zero,signProd,range_zero,Finset.prod_empty,
      one_mul,jet,show test m 0 x = (fun z => MeridianFourier.wave (sineParity m) (B*x*z)) by ext z; simp [test] ]
    exact (h.wave x).symm
  | succ p ih =>
    rw [iteratedDeriv_succ,ih]
    exact funext (fun x => (realJet_diff _ _ _ _ _ x).deriv)

end
end SphericalDesigns.Construction.Bessel
