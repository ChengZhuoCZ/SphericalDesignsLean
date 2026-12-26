import SphericalDesigns.Arc.Range
import SphericalDesigns.Bessel.Quadratic

/-! Finite linear rows for the signed square estimate. Include the
Bessel tail in the last scalar remainder before squaring. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel
noncomputable section
set_option maxHeartbeats 1200000

def Box.g (C : Box) (i : Bool) (k : ℕ) := b k * C.mid k i
def Box.h (C : Box) (i : Bool) (η : ℝ) (k : ℕ) := b k * C.spread k i η
def count := range 15
def combination (u D : ℕ → ℝ) := ∑ k ∈ count, u k*D k
def jump (δ s a c : ℝ) (i : Bool) (k : ℕ) := b k * effective δ s a c i k

def sample (F : Jets) (t δ s a c : ℝ) (i : Bool) :=
  divided s i (a*F 0 (t+(δ+s))) (c*F 0 (t+(δ-s)))

variable {C : Box} {δ s a c η t : ℝ} {i : Bool} {F : Jets}

lemma term_id (F : Jets) (t δ s a c : ℝ) (i : Bool) :
    divided s i (a*terms F 15 t (δ+s)) (c*terms F 15 t (δ-s)) =
      combination (jump δ s a c i) (fun k => F k t) := by
  cases i <;> simp only [divided,pm,terms,combination,count,jump,effective,
    Bool.false_eq_true,if_true,if_false,mul_sum,←sum_neg_distrib,←sum_add_distrib,sum_div]
  all_goals exact sum_congr rfl fun k _ => by ring

lemma Inside.combine_le (h : Inside C δ s) (p : 0 < scale C.l i)
    (ha : |a-1| ≤ η) (hc : |c-1| ≤ η) {D P : ℕ → ℝ} {r : ℝ}
    (e : ∀ k ∈ count, |P k-D k| ≤ r) :
    |combination (jump δ s a c i) P - combination (C.g i) D| ≤
      (∑ k ∈ count, C.h i η k * |D k|) +
        (∑ k ∈ count, (|C.g i k| + C.h i η k))*r := by
  rw [combination,combination,←sum_sub_distrib,sum_mul,←sum_add_distrib]
  refine (abs_sum_le_sum_abs ..).trans ?_
  apply sum_le_sum
  intro k hk
  let u := jump δ s a c i k
  let v := C.g i k
  have gap : |u-v| ≤ C.h i η k := by
    dsimp only [u,v,jump,Box.g,Box.h]
    rw [←mul_sub,abs_mul,abs_of_pos (b_pos _)]
    exact mul_le_mul_of_nonneg_left (h.effective_le p ha hc k) (b_pos _).le
  have ab : |u| ≤ |v| + C.h i η k := by
    simpa using (abs_add_le v (u-v)).trans (add_le_add le_rfl gap)
  rw [show jump δ s a c i k * P k - C.g i k * D k =
    (u-v)*D k + u*(P k-D k) by change u*P k - v*D k = _; ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  exact add_le_add (mul_le_mul_of_nonneg_right gap (abs_nonneg _))
    (mul_le_mul ab (e k hk) (abs_nonneg _) ((abs_nonneg _).trans ab))

lemma mult_pos (ha : |a-1| ≤ η) : |a| ≤ 1+η := by
  rw [abs_le] at ha ⊢
  constructor <;> linarith only [ha.1,ha.2]

lemma Inside.sample_le (h : Inside C δ s) (p : 0 < scale C.l i)
    (ha : |a-1| ≤ η) (hc : |c-1| ≤ η) {R : ℝ}
    (bound : ∀ d, |d| ≤ C.z+C.u → |F 0 (C.t+d) - terms F 15 C.t d| ≤ R) :
    |sample F C.t δ s a c i - combination (jump δ s a c i) (fun k => F k C.t)| ≤
      (1+η)*R / scale C.l i := by
  rw [sample,← term_id,divided_sub,←mul_sub,←mul_sub]
  have ep : 0 ≤ 1+η := (abs_nonneg _).trans (mult_pos ha)
  apply h.divided_le p
  · rw [abs_mul]
    exact mul_le_mul (mult_pos ha) (bound _ h.plus) (abs_nonneg _) ep
  · rw [abs_mul]
    exact mul_le_mul (mult_pos hc) (bound _ h.minus) (abs_nonneg _) ep

def Box.charge (C : Box) (i : Bool) (η : ℝ) :=
  ∑ k ∈ count, (|C.g i k| + C.h i η k)

def Box.tail (C : Box) (i : Bool) (η : ℝ) (m : ℕ) (e : Bool) :=
  (1+η)*b 15*(C.z+C.u)^15*multiplier m 15 (|C.t|+1) e / scale C.l i +
    C.charge i η * (1/10^47)

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {south : Bool} {A : ℕ → ℝ}

def data (m N : ℕ) (a : ℕ → ℝ) (e : Bool) (t : ℝ) (k : ℕ) := approximant m N a e k t

theorem Inside.approx (h : Inside C δ s) (p : 0 < scale C.l i)
    (ha : |a-1| ≤ η) (hc : |c-1| ≤ η) (d : C.z+C.u ≤ 1)
    (sp : Spectrum m L n v south A) (g : Counts.Grid L n row)
    (r : Fin 4) (e : Bool) (lo : 0 ≤ C.t) (hi : C.t ≤ (Transition.τ (Transition.g2 r):ℝ)) :
    let D := data m (degree r) (vector L n A) e C.t
    |sample (field L n m A e) C.t δ s a c i - combination (C.g i) D| ≤
      (∑ k ∈ count, C.h i η k * |D k|) + C.tail i η m e * √(size L n A) := by
  intro D
  let F := field L n m A e
  let P := fun j => F j C.t
  have q := h.sample_le p ha hc (F:=F) (fun _ hd => field_taylor g A m e hd d)
  have u := h.combine_le p ha hc (D:=D) (P:=P) (r:=1/10^47 * √(size L n A))
    (fun j hj => sp.diff_le g r e (Nat.le_of_lt_succ (mem_range.mp hj)) lo hi)
  refine (abs_sub_le _ (combination (jump δ s a c i) P) _).trans ((add_le_add q u).trans_eq ?_)
  rw [Box.tail,Box.charge]
  ring

end
end SphericalDesigns.Construction.Arc
