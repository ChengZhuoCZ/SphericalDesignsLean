import SphericalDesigns.Dense.Products
import SphericalDesigns.Dense.Polynomials

/-! Replace the two reference tables by the continuous quadratic
form. Only open-interval pointwise identities will be needed. -/
namespace SphericalDesigns.Dense
open Finset Real MeasureTheory
open scoped Interval
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def exactEnergy (d p h : ℕ) (x : Vec) :=
  quad d x (vInt p) + quad d x (hInt p) * (h:ℝ)^2
def timeForm (d p h : ℕ) (x : Vec) (θ : ℝ) :=
  quad d x (fun u i => vp p u i θ) + quad d x (fun u i => hp p u i θ) * (h:ℝ)^2

variable {d p m l h : ℕ} {x : Vec}

lemma quad_diff {A : Square} {B : Kernel} {e : ℝ}
    (w : ∀ u < d, ∀ i < d, |(A u i:ℝ)/2^164-B u i| ≤ e) :
    |value d x A-quad d x B| ≤ e*size d x^2 := by
  have a := quad_small x (d:=d) (A:=fun u i => (A u i:ℝ)/2^164-B u i) w
  rw [quad_sub] at a
  have v : quad d x (fun u i => (A u i:ℝ)/2^164) = value d x A := by
    simp only [div_eq_inv_mul]
    rw [quad_smul,value,div_eq_inv_mul]
  rwa [v] at a

lemma energy_error (a : d ≤ 512) (r : p ≤ 1) (k : h ≤ 999) :
    |energy0 d p h x-exactEnergy d p h x| ≤ (1/10^36)*size d x^2 := by
  have v := quad_diff (A:=vert p) (B:=vInt p) (d:=d) (x:=x)
    (fun _ y _ z => vInt_error (y.trans_le a) (z.trans_le a) r)
  have q := quad_diff (A:=horiz p) (B:=hInt p) (d:=d) (x:=x)
    (fun _ y _ z => hInt_error (y.trans_le a) (z.trans_le a) r)
  have j : |(h:ℝ)^2| ≤ 10^6 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact_mod_cast (Nat.pow_le_pow_left k 2).trans (by decide : (999:ℕ)^2 ≤ 10^6)
  rw [energy0,exactEnergy,add_sub_add_comm,←sub_mul]
  exact (add_bound v (mul_bound q j)).trans (by linarith only [sq_nonneg (size d x)])

lemma quad_cont (x : Vec) (d : ℕ) {F : ℕ → ℕ → ℝ → ℝ} (h : ∀ u i, Continuous (F u i)) :
    Continuous (fun θ => quad d x (fun u i => F u i θ)) := by
  unfold quad
  exact continuous_finset_sum _ fun _ _ => continuous_finset_sum _ fun _ _ =>
    ((h ..).mul continuous_const).mul continuous_const

lemma quad_integral (x : Vec) (d : ℕ) {F : ℕ → ℕ → ℝ → ℝ} (h : ∀ u i, Continuous (F u i)) :
    (∫ θ in (0:ℝ)..π, quad d x (fun u i => F u i θ)) =
      quad d x (fun u i => ∫ θ in (0:ℝ)..π, F u i θ) := by
  have c (u i : ℕ) : Continuous (fun θ => F u i θ*x u*x i) :=
    ((h ..).mul continuous_const).mul continuous_const
  unfold quad
  rw [intervalIntegral.integral_finset_sum (fun u _ =>
    (continuous_finset_sum _ (fun i _ => c u i)).intervalIntegrable ..)]
  apply sum_congr rfl;intro u _
  rw [intervalIntegral.integral_finset_sum (fun i _ => (c u i).intervalIntegrable ..)]
  apply sum_congr rfl;intro i _
  rw [intervalIntegral.integral_mul_const,intervalIntegral.integral_mul_const]

lemma time_cont (d p h : ℕ) (x : Vec) : Continuous (timeForm d p h x) :=
  (quad_cont x d (vp_cont p)).add ((quad_cont x d (hp_cont p)).mul continuous_const)

lemma time_integral (d p h : ℕ) (x : Vec) :
    (∫ θ in (0:ℝ)..π, timeForm d p h x θ) = exactEnergy d p h x := by
  unfold timeForm
  rw [intervalIntegral.integral_add ((quad_cont x d (vp_cont p)).intervalIntegrable ..)
      (((quad_cont x d (hp_cont p)).mul continuous_const).intervalIntegrable ..),
    intervalIntegral.integral_mul_const,quad_integral _ _ (vp_cont p),quad_integral _ _ (hp_cont p)]
  rfl

lemma quad_agree {A B : Kernel} (t : ∀ u < d, ∀ i < d, A u i = B u i) :
    quad d x A = quad d x B := by
  unfold quad
  refine sum_congr rfl fun u h => sum_congr rfl fun i v => ?_
  rw [t u (mem_range.mp h) i (mem_range.mp v)]

lemma vv (p : ℕ) (a : d ≤ 512) (x : Vec) (θ : ℝ) :
    quad d x (fun u i => vp p u i θ) = sin θ/2*dot d x (waveD p θ)^2 := by
  rw [←quad_outer,←quad_smul]
  exact quad_agree (fun _ h i _ => vp_eval (h.trans_le a) p i θ)

lemma hh (p : ℕ) (a : d ≤ 512) (x : Vec) (θ : ℝ) :
    2*sin θ*quad d x (fun u i => hp p u i θ) =
      dot d x (waveF p θ)^2 - (if p=0 then 1 else 0)*(∑ i ∈ range d, x i)^2 := by
  have q : (∑ i ∈ range d, x i) = dot d x (fun _ => 1) := by simp [dot]
  rw [←quad_smul,q,←quad_outer,←quad_outer,←quad_smul,←quad_sub]
  apply quad_agree;intro u h i _
  rw [hp_eval (h.trans_le a)]
  simp

lemma time_eval (a : d ≤ 512) (z : h = 0 ∨ p ≠ 0 ∨ ∑ i ∈ range d, x i = 0)
    {θ : ℝ} (t : sin θ ≠ 0) :
    timeForm d p h x θ =
      (sin θ/2)*(dot d x (waveD p θ)^2 + (h * dot d x (waveF p θ)/sin θ)^2) := by
  rw [timeForm,vv p a]
  have b := hh p a x θ
  rcases z with rfl|v|v
  · simp
  all_goals
    simp only [v,if_false,zero_pow (by decide : 2 ≠ 0),mul_zero,sub_zero] at b
    field_simp
    linear_combination (h:ℝ)^2 * b

theorem to_integral {A : Chart} {D : Data} (q : Layout A) (v : Shape D) (e : Match A p D)
    (r : m < D.L) (o : m%2 = D.p) (k : l ≤ m) (n : m ≤ h) (t : h < D.L)
    (b : polynomialOk (dim D) p D.bank.poly = true) (u : Difference.Moments (dim D) p m x)
    (a : l = 0 → x 0 = 0) {bs : List Batch}
    (w : ∀ i < dim D, ∀ j < dim D, |err D l h bs i j| ≤ 2^155) :
    A.margin*(∫ θ in (0:ℝ)..π, timeForm (dim D) p h x θ) ≤
      collected A (dim D) p l h x := by
  rw [time_integral]
  have g := Difference.sampled q v e r o k n t b u a w
  have j : |(A.margin:ℝ)| ≤ 2^18 := by
    rw [abs_of_nonneg (Nat.cast_nonneg _),←e.margin];exact_mod_cast v.mag
  have y := mul_bound j (energy_error (x:=x) v.width.2 (e.parity ▸ v.bit) (t.le.trans v.high))
  linarith only [g,(abs_le.mp y).1,sq_nonneg (size (dim D) x)]

end
end SphericalDesigns.Dense
