import SphericalDesigns.Dense.Reflection

/-! Move the constraints on the half-grid to the full grid.
The central component receives both contributions in the even case. -/
namespace SphericalDesigns.Dense.Difference
open Finset
noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

def right (d p : ℕ) (x : Vec) (i : ℕ) :=
  if start d p ≤ i then x (i-start d p) else 0
def extend (d p : ℕ) (x : Vec) (i : ℕ) :=
  right d p x i + sign p*right d p x (last d p-i)

def Moments (d p m : ℕ) (x : Vec) :=
  ∀ j < m, j%2 = p → ∑ i ∈ range d, x i * freq p i ^ j = 0

variable {x y : Vec} {d p m j N : ℕ}

lemma last_eq (a : 2 ≤ d) (p : ℕ) : last d p + 1 = start d p + d := by
  unfold last start;omega

lemma right_dot (a : 2 ≤ d) (p : ℕ) (x y : Vec) :
    dot (last d p+1) (right d p x) y = dot d x (fun i => y (start d p+i)) := by
  rw [dot,last_eq a,sum_range_add,sum_eq_zero (fun i hi => ?_),zero_add,dot]
  · apply sum_congr rfl;intro i _;simp [right]
  · rw [right,if_neg (not_le.mpr (mem_range.mp hi)),zero_mul]

lemma right_size (a : 2 ≤ d) (p : ℕ) (x : Vec) :
    size (last d p+1) (right d p x) = size d x := by
  simpa [dot,size,right,apply_ite abs] using right_dot a p (fun i => |x i|) (fun _ => 1)

lemma reflect_sum (N : ℕ) (f : Vec) :
    ∑ i ∈ range (N+1), f (N-i) = ∑ i ∈ range (N+1), f i := by
  simpa only [Nat.add_sub_cancel] using sum_range_reflect f (N+1)

lemma size_extend (a : 2 ≤ d) (p : ℕ) (x : Vec) :
    size (last d p+1) (extend d p x) ≤ 2*size d x := by
  unfold size extend
  apply (sum_le_sum (fun i _ => abs_add_le ..)).trans
  simp only [abs_mul,sign_abs,one_mul,sum_add_distrib]
  rw [reflect_sum (last d p) (fun i => |right d p x i|)]
  change size _ _ + size _ _ ≤ 2*size d x
  rw [right_size a];ring_nf;exact le_rfl

lemma extend_eq (a : 2 ≤ d) (h : Parity (last d p) j y) :
    dot (last d p+1) (extend d p x) y =
      (1+sign p*sign j)*dot d x (fun i => y (start d p+i)) := by
  let N := last d p
  have r : ∑ i ∈ range (N+1), sign p*right d p x (N-i)*y i =
      sign p*sign j*dot (N+1) (right d p x) y := by
    rw [←reflect_sum N (fun i => sign p*right d p x (N-i)*y i),dot,mul_sum]
    apply sum_congr rfl;intro i hi
    have l : i ≤ N := Nat.lt_succ_iff.mp (mem_range.mp hi)
    rw [Nat.sub_sub_self l,h i l];ring
  rw [←right_dot a,dot]
  simp only [extend,add_mul,sum_add_distrib]
  rw [r]
  unfold dot;ring

lemma extend_dot (a : 2 ≤ d) (b : p ≤ 1) (x f : Vec) :
    dot (last d p+1) (extend d p x) (mirror d p f) = 2*dot d x f := by
  rw [extend_eq a (mirror_parity a b f),sign_sq,one_add_one_eq_two]
  simp only [mirror_at]

lemma power_parity (N j : ℕ) : Parity N j (fun i => (2*(i:ℝ)-N)^j) := by
  intro i h
  dsimp only
  rw [Nat.cast_sub h,sign,←mul_pow]
  congr 1;ring

lemma sign_mod (j : ℕ) : sign j = sign (j%2) := by
  unfold sign
  conv_lhs => rw [←Nat.mod_add_div j 2,pow_add,pow_mul]
  norm_num

lemma sign_different (a : p ≤ 1) (h : j%2 ≠ p) : 1+sign p*sign j = 0 := by
  rw [sign_mod j]
  rcases Nat.mod_two_eq_zero_or_one j with u|u
  · rw [u,show p = 1 by omega];norm_num [sign]
  · rw [u,show p = 0 by omega];norm_num [sign]

lemma Moments.full (a : 2 ≤ d) (b : p ≤ 1) (h : Moments d p m x) :
    Monomials (last d p) m (extend d p x) := by
  intro j hj
  change dot _ _ (fun i => (2*(i:ℝ)-last d p)^j) = 0
  rw [extend_eq a (power_parity (last d p) j)]
  by_cases u : j%2=p
  · have w (i : ℕ) : 2*((start d p+i:ℕ):ℝ)-last d p = freq p i := by
      unfold start last freq;push_cast;ring
    simp only [w,dot,h j hj u,mul_zero]
  · rw [sign_different b u,zero_mul]

end
end SphericalDesigns.Dense.Difference
