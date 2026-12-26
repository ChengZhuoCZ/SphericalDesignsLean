import SphericalDesigns.Bessel.Quadratic
import SphericalDesigns.Enclosure.Tables

/-! Error estimates for the inputs to the Wronskian and boundary terms.
The off-diagonal gap is bounded below uniformly in both indices. -/
namespace SphericalDesigns.Construction.Moments
open Bessel Real
noncomputable section
set_option maxHeartbeats 1500000

def factor (i : ℕ) (b : ℝ) (z : ℕ → ℝ) := (i:ℝ)*z i - b*z (i+1)
def cross (i k : ℕ) (b : ℝ) (z : ℕ → ℝ) :=
  b*(factor i b z*z k - z i*factor k b z)
def last (i k : ℕ) (b : ℝ) (z : ℕ → ℝ) :=
  b^2/2*(z i*z k + factor i b z*z k + z i*factor k b z)

def trueJ (b : ℝ) (i : ℕ) := jv i b

lemma factor_exact (b : ℝ) (i : ℕ) : factor i b (trueJ b) = b*dj i b :=
  (dj_upper ..).symm

lemma cross_exact (b : ℝ) {i k : ℕ} (ne : i ≠ k) :
    cross i k b (trueJ b) = (eigen i-eigen k)*I 0 i k b := by
  rw [I_zero ne, mul_div_cancel₀ _ (eigen_ne ne),cross,factor_exact,factor_exact]
  unfold trueJ
  ring

lemma last_exact (b : ℝ) (i k : ℕ) : U i k b =
    I 3 i k b - (eigen i+eigen k)/2*I 1 i k b + last i k b (trueJ b) := by
  rw [U,last,factor_exact,factor_exact]
  unfold trueJ
  ring

lemma gap {i k : ℕ} (lt : i < k) : 1 ≤ |eigen i-eigen k| := by
  have h : (i:ℝ)+1 ≤ k := by exact_mod_cast lt
  rw [abs_sub_comm]
  refine le_trans ?_ (le_abs_self _)
  unfold eigen
  nlinarith only [h, Nat.cast_nonneg (α:=ℝ) i]

lemma trueJ_bound (b : ℝ) (i : ℕ) : |trueJ b i| ≤ 1 := by
  have p : mass i (b/B) ≤ 1 := (mass_le ..).trans
    ((tail_mono (Nat.zero_le _) _).trans_eq (by simp [tail]))
  have g : J i (b/B)^2 ≤ 1 := (le_mul_of_one_le_left (sq_nonneg _)
    (by simp [dim] : 1 ≤ dim i)).trans p
  unfold trueJ jv
  exact abs_le.mpr (by constructor <;> nlinarith only [g])

structure Input (b : ℝ) (z : ℕ → ℝ) : Prop where
  lo : 0 ≤ b
  hi : b ≤ B*(Transition.τ (Transition.g2 3):ℝ)
  near : ∀ i ≤ 2161, |z i - trueJ b i| ≤ 1/10^80

variable {b : ℝ} {z : ℕ → ℝ} {i k : ℕ}

lemma Input.size (h : Input b z) : |b| ≤ 2000 := by
  rw [abs_of_nonneg h.lo]
  exact h.hi.trans (radius 3)

lemma Input.bound (h : Input b z) (hi : i ≤ 2161) : |z i| ≤ 2 :=
  (abs_sub_abs_le_abs_sub (z i) (trueJ b i) |>.trans (h.near i hi) |>.trans
    (by norm_num : (1:ℝ)/10^80 ≤ 1)) |> fun a => by linarith only [a,trueJ_bound b i]

lemma Input.pair (h : Input b z) (hi : i ≤ 2161) (hk : k ≤ 2161) :
    |z i*z k - trueJ b i*trueJ b k| ≤ 3/10^80 := by
  rw [show z i*z k - trueJ b i*trueJ b k =
    (z i-trueJ b i)*z k+trueJ b i*(z k-trueJ b k) by ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  exact (add_le_add (mul_le_mul (h.near i hi) (h.bound hk) (abs_nonneg _) (by norm_num))
    (mul_le_mul (trueJ_bound ..) (h.near k hk) (abs_nonneg _) zero_le_one)).trans (by norm_num)

lemma Input.mixed (h : Input b z) (hi : i ≤ 2160) (hk : k ≤ 2161) :
    |factor i b z*z k - factor i b (trueJ b)*trueJ b k| ≤ 1/10^75 := by
  rw [show factor i b z*z k - factor i b (trueJ b)*trueJ b k =
    i*(z i*z k-trueJ b i*trueJ b k) - b*(z (i+1)*z k-trueJ b (i+1)*trueJ b k)
      by unfold factor;ring]
  refine (abs_sub ..).trans ?_
  rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg _)]
  exact (add_le_add (mul_le_mul (show (i:ℝ) ≤ 2160 by exact_mod_cast hi)
    (h.pair (by omega) hk) (abs_nonneg _) (by norm_num))
    (mul_le_mul h.size (h.pair (by omega) hk) (abs_nonneg _) (by norm_num))).trans
      (by norm_num)

lemma Input.cross_error (h : Input b z) (hi : i ≤ 2160) (hk : k ≤ 2160) :
    |cross i k b z - cross i k b (trueJ b)| ≤ 1/10^71 := by
  rw [cross,cross,←mul_sub,sub_sub_sub_comm,mul_comm (z i),mul_comm (trueJ b i),abs_mul]
  exact (mul_le_mul h.size ((abs_sub ..).trans (add_le_add
    (h.mixed hi (by omega)) (h.mixed hk (by omega)))) (abs_nonneg _) (by norm_num)).trans
      (by norm_num)

lemma Input.last_error (h : Input b z) (hi : i ≤ 2160) (hk : k ≤ 2160) :
    |last i k b z - last i k b (trueJ b)| ≤ 1/10^67 := by
  rw [last,last,←mul_sub,add_sub_add_comm,add_sub_add_comm,
    mul_comm (z i) (factor ..),mul_comm (trueJ b i) (factor ..),abs_mul,abs_div,abs_pow]
  apply le_trans (mul_le_mul (div_le_div_of_nonneg_right
    (pow_le_pow_left₀ (abs_nonneg _) h.size 2) (abs_nonneg _))
    ((abs_add_le ..).trans (add_le_add ((abs_add_le ..).trans
      (add_le_add (h.pair (by omega) (by omega)) (h.mixed hi (by omega))))
      (h.mixed hk (by omega)))) (abs_nonneg _) (by positivity))
  norm_num

end
end SphericalDesigns.Construction.Moments
