import SphericalDesigns.Dense.Columns

/-! Translate the stored outer products to squares of actual linear
functionals, keeping track of the factor 2^164. -/
namespace SphericalDesigns.Dense
open Real Finset
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def value (d : ℕ) (x : Vec) (A : Square) :=
  quad d x (fun u i => (A u i:ℝ)) / 2^164
def weighted (r : ℤ) (s : ℝ) := (r:ℝ)*s^2
def rankOne (d b : ℕ) (r z : ℤ) (u i : ℕ) := r*outer d b z u i

variable {d b : ℕ} {z r : ℤ} {X e B : ℝ} {y v : Vec} (x : Vec)

lemma value_add (A B : Square) :
    value d x (fun u i => A u i+B u i) = value d x A+value d x B := by
  simp only [value,Int.cast_add,quad_add,add_div]

lemma value_sub (A B : Square) :
    value d x (fun u i => A u i-B u i) = value d x A-value d x B := by
  simp only [value,Int.cast_sub,quad_sub,sub_div]

lemma value_mul (a : ℤ) (A : Square) :
    value d x (fun u i => A u i*a) = value d x A*(a:ℝ) := by
  have l : (fun u i => (↑(A u i * a):ℝ)) = fun u i => (a:ℝ)*(A u i:ℝ) := by
    funext u i;rw [mul_comm,Int.cast_mul]
  rw [value,l,quad_smul,value];ring

lemma value_zero : value d x (fun _ _ => 0) = 0 := by simp [value,quad]

lemma value_rank (d b : ℕ) (r z : ℤ) :
    value d x (rankOne d b r z) = weighted r (dot d x (rawCol d b z)) := by
  let y := rawCol d b z
  have w : (fun u i => (rankOne d b r z u i:ℝ)) =
      fun u i => ((r:ℝ)*2^164)*(y u*y i) := by
    funext u i;simp only [rankOne,outer,Int.cast_mul,y,rawCol,T];ring
  rw [value,w,quad_smul,quad_outer,weighted]
  dsimp only [y]
  ring

lemma dot_bound (h : ∀ i < d, |y i| ≤ B) : |dot d x y| ≤ B*size d x := by
  rw [dot,size,mul_sum]
  apply (abs_sum_le_sum_abs ..).trans
  apply sum_le_sum;intro i m
  rw [mul_comm,abs_mul]
  exact mul_le_mul_of_nonneg_right (h i (mem_range.mp m)) (abs_nonneg _)

lemma dot_sub (u v : Vec) :
    dot d x (fun i => u i-v i) = dot d x u - dot d x v := by
  simp only [dot,mul_sub,sum_sub_distrib]

lemma dot_add (u v : Vec) :
    dot d x (fun i => u i+v i) = dot d x u + dot d x v := by
  simp only [dot,mul_add,sum_add_distrib]

lemma dot_scale (a : ℝ) (u : Vec) : dot d x (fun i => a*u i) = a*dot d x u := by
  rw [dot,dot,mul_sum];exact sum_congr rfl (fun _ _ => by ring)

lemma dot_congr {x' y' : Vec} (h : ∀ j < d, x j*y j = x' j*y' j) :
    dot d x y = dot d x' y' := sum_congr rfl fun _ e => h _ (mem_range.mp e)

lemma Near.squared (h : Near d X e y v) :
    |dot d x y ^ 2 - dot d x v ^ 2| ≤ e*(e+2*X)*size d x^2 := by
  have a : |dot d x y-dot d x v| ≤ e*size d x := by
    rw [←dot_sub]; exact dot_bound x h.diff
  have b : |dot d x y+dot d x v| ≤ (e+2*X)*size d x := by
    rw [←dot_add];apply dot_bound
    intro i m
    rw [show y i+v i = (y i-v i)+(v i+v i) by ring]
    exact (add_bound (h.diff i m) (add_bound (h.cap i m) (h.cap i m))).trans_eq (by ring)
  rw [sq_sub_sq, mul_comm (dot d x y + dot d x v)]
  exact (mul_bound a b).trans_eq (by ring)

lemma Near.cost (h : Near d X e (rawCol d b z) y) (u : |r| ≤ 2^30) {R : ℝ}
    (m : 2^30*(e*(e+2*X)) ≤ R) :
    |value d x (rankOne d b r z)-weighted r (dot d x y)| ≤ R*size d x ^ 2 := by
  rw [value_rank,weighted,weighted,←mul_sub]
  have w : |(r:ℝ)| ≤ 2^30 := by exact_mod_cast u
  exact (mul_bound w (h.squared x)).trans (by rw [←mul_assoc];gcongr)

lemma Near.fee (h : Near d 2 (1/10^24) (rawCol d b z) y) (u : |r| ≤ 2^62) :
    |value d x (rankOne d b r z)-weighted r (dot d x y)| ≤ (2/10^5)*size d x ^ 2 := by
  rw [value_rank,weighted,weighted,←mul_sub]
  have w : |(r:ℝ)| ≤ 2^62 := by exact_mod_cast u
  exact (mul_bound w (h.squared x)).trans (by
    rw [←mul_assoc];apply mul_le_mul_of_nonneg_right _ (sq_nonneg _);norm_num)

end
end SphericalDesigns.Dense
