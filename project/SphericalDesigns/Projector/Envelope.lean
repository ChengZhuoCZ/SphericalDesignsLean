import SphericalDesigns.Projector.List

/-! Affine estimates with two common parameters. The scalar l is one
for the inhomogeneous system and zero for its homogeneous part. -/
namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536

def Near (l r : ℝ) (c d : ℤ) (x : ℝ) := |10^9*x-l*c| ≤ r*d
def On (l r : ℝ) (b : Band) (x : ℕ → ℝ) :=
  ∀ j < 256, Near l r (readNum b.mid j) (readNum b.rad j) (x j)
def hdot (f : ℕ → ℤ) (x : ℕ → ℝ) : ℝ :=
  ∑ v ∈ range 256, (f v:ℝ)*x (255-v)

variable {l r : ℝ} {q : Row} {g : Goal} {T : Bank} {W : Limits}

lemma Near.add {a b c d : ℤ} {x y : ℝ}
    (h : Near l r a b x) (k : Near l r c d y) : Near l r (a+c) (b+d) (x+y) := by
  rw [Near,Int.cast_add,Int.cast_add,mul_add,mul_add,mul_add,
    show ∀ a b c d : ℝ, a + b - (c + d) = (a-c)+(b-d) by intros;ring]
  exact (abs_add_le ..).trans (add_le_add h k)

lemma dot_on {b : Band} {x : ℕ → ℝ} (a : On l r b x)
    {f : ℕ → ℤ} (h : ∀ i, |f i| < 2^115) :
    Near l r (bill (zword 160 256 f) b).1 (bill (zword 160 256 f) b).2 (hdot f x) := by
  simp only [Near,hdot,bill,product_eq h,mag_eq h,Int.cast_sum,Int.cast_mul,Int.cast_abs,
    mul_sum,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans (sum_le_sum ?_)
  intro i hi
  have k := mul_le_mul_of_nonneg_left (a (255-i) (by omega)) (abs_nonneg (f i:ℝ))
  unfold Near at k
  rw [←abs_mul] at k
  convert k using 1
  · congr 1;ring
  · ring

def total (T : Bank) (g : Goal) (q : Row) (x : ℕ → ℕ → ℝ) :=
  ∑ k ∈ range 18, hdot (coef q g T k) (x k)

theorem all_on {x : ℕ → ℕ → ℝ} (h : Safe q)
    (a : ∀ k < 18, On l r (W.source k) (x k)) :
    Near l r (physical T W g q).1 (physical T W g q).2 (total T g q x) := by
  simp only [physical,total,spend_eq,Near,Int.cast_sum,mul_sum,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans (sum_le_sum ?_)
  intro i hi
  rw [coef_eq _ _ _ h]
  exact dot_on (a i (mem_range.mp hi)) (coef_lt g T i h)

theorem body_on {s : Bool} {x : ℕ → ℝ} (h : Safe q)
    (a : On l r (W.body s) x) :
    Near l r (bill (vectorWord q g s) (W.body s)).1 (bill (vectorWord q g s) (W.body s)).2
      (hdot (vec q g s) x) := by
  rw [vector_eq]
  exact dot_on a (fun i => (vec_lt h g s i).trans (by norm_num))

def subtract (a b : ℝ) (W : Limits) (x : ℕ → ℕ → ℝ) (k j : ℕ) :=
  if k=0 then x k j - (a*readNum W.A j + b*readNum W.B j)/10^9 else x k j

def fee (T : Bank) (W : Limits) (g : Goal) (q : Row) :=
  |sumProd (coefWord q g T 0) W.A| + |sumProd (coefWord q g T 0) W.B|

theorem deduct (h : Safe q) (x : ℕ → ℕ → ℝ) {a b : ℝ} (ha : |a| ≤ r) (hb : |b| ≤ r) :
    |10^9*(total T g q x-total T g q (subtract a b W x))| ≤ r*(fee T W g q:ℝ) := by
  let f := coef q g T 0
  have e (Y : ℕ) : (sumProd (coefWord q g T 0) Y:ℝ) =
      ∑ j ∈ range 256, (f j:ℝ)*readNum Y (255-j) := by
    rw [coef_eq _ _ _ h,product_eq (coef_lt g T 0 h),Int.cast_sum];simp [f]
  have d : 10^9*(total T g q x-total T g q (subtract a b W x)) =
      a*sumProd (coefWord q g T 0) W.A + b*sumProd (coefWord q g T 0) W.B := by
    rw [total,total,←sum_sub_distrib,sum_eq_single_of_mem 0 (mem_range.mpr (by decide : 0 < 18))]
    · rw [hdot,hdot,e,e,←sum_sub_distrib,mul_sum,mul_sum,mul_sum,←sum_add_distrib]
      apply sum_congr rfl
      intro i _
      simp only [subtract,ite_true,f];ring
    · intro i _ hi
      simp [show subtract a b W x i = x i from funext (fun j => by simp [subtract,hi])]
  rw [d,fee,Int.cast_add,Int.cast_abs,Int.cast_abs,mul_add]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  exact add_le_add (mul_le_mul_of_nonneg_right ha (abs_nonneg _))
    (mul_le_mul_of_nonneg_right hb (abs_nonneg _))

end
end SphericalDesigns.Construction.Projector
