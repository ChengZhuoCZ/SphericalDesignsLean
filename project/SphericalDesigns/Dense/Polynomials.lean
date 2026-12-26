import SphericalDesigns.Dense.Embedding
import SphericalDesigns.Dense.Discrete

/-! The auxiliary columns are only approximate discrete polynomials.
Residue, spectral gap and the vanishing moments suffice for removing
all of them, regardless of their normalization. -/
namespace SphericalDesigns.Dense.Difference
open Finset
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

variable {D : Data} {d p j l m h : ℕ} {z : ℤ} {x : Vec}

lemma column_small (a : 2 ≤ d) (v : d ≤ 512) (b : p ≤ 1) (r : m ≤ 999)
    (n : m ≤ last d p) (e : 2*j+p < m) (w : Code d 83 z)
    (k : polyOk d p j z = true) (u : Moments d p m x) :
    |dot d x (rawCol d 83 z)| ≤ 1/2^50*size d x := by
  have l : last d p + 1 ≤ 1024 := by unfold last;omega
  have t := approximate l (e.le.trans n) ((u.full a b).vanish.mono e)
    (full_bound a b (field d 83 z) fun _ i => read_poly a v b (e.le.trans r) w k i)
  unfold doubled at t
  rw [extend_dot a b,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)] at t
  have f : rawCol d 83 z = fun i => (1/T)*integerVec (field d 83 z) i := by
    funext i;unfold rawCol integerVec;ring
  rw [f,dot_scale,abs_mul,abs_of_pos (by unfold T;positivity : (0:ℝ)<1/T)]
  unfold T
  linarith only [t,size_extend a p x]

def inspected (d p : ℕ) (ys : List ℤ) : ℕ → Bool :=
  List.rec (motive:=fun _ => ℕ → Bool) (fun _ => true)
    (fun z _ rest j => polyOk d p j z && rest (j+1)) ys

lemma inspected_mem {ys : List ℤ} (t : inspected d p ys j = true)
    (q : z ∈ ys.take l) : ∃ i < j+l, polyOk d p i z = true := by
  induction ys generalizing j l with
  | nil => simp at q
  | cons y ys ih =>
    change (polyOk d p j y && inspected d p ys (j+1)) = true at t
    rw [Bool.and_eq_true] at t
    cases l with
    | zero => simp at q
    | succ l =>
      rw [List.take_succ_cons,List.mem_cons] at q
      rcases q with rfl|q
      · exact ⟨j,by omega,t.1⟩
      · obtain ⟨i,r,w⟩ := ih t.2 q
        exact ⟨i,by omega,w⟩

lemma sum_basis_bound (ys : List ℤ) (w : ∀ z ∈ ys, |dot d x (rawCol d 83 z)| ≤ 1/2^50*size d x) :
    value d x (basis d ys) ≤ ys.length*(1/2^23)*size d x ^ 2 := by
  induction ys with
  | nil => simp [value,basis,quad]
  | cons z ys ih =>
    rw [List.forall_mem_cons] at w
    have b : basis d (z::ys) = fun u i => rankOne d 83 exponentP z u i + basis d ys u i := by
      funext u i;simp [basis,rankOne]
    rw [b,value_add,value_rank,List.length_cons,Nat.cast_add,Nat.cast_one,weighted,exponentP]
    push_cast
    have t := pow_le_pow_left₀ (abs_nonneg _) w.1 2
    rw [sq_abs] at t
    linarith only [t,ih w.2]

theorem remove_basis (v : Shape D) (r : m < D.L) (e : m%2 = D.p) (k : l ≤ m)
    (b : polynomialOk (dim D) D.p D.bank.poly = true) (u : Moments (dim D) D.p m x) :
    value (dim D) x (basis (dim D) (D.bank.poly.take (l/2))) ≤
      1/10000 * size (dim D) x ^ 2 := by
  have z (y : ℤ) (j : y ∈ D.bank.poly.take (l/2)) :
      |dot (dim D) x (rawCol (dim D) 83 y)| ≤ 1/2^50*size (dim D) x := by
    obtain ⟨i,o,a⟩ := inspected_mem (d:=dim D) (p:=D.p) (j:=0) b j
    have low := v.low
    have high := v.high
    have bit := v.bit
    exact column_small (by unfold dim;omega) v.width.2 v.bit (by omega)
      (by unfold last dim;omega) (by omega) (v.poly y (List.mem_of_mem_take j)) a u
  have y : ((D.bank.poly.take (l/2)).length:ℝ) ≤ 512 := by
    exact_mod_cast (List.length_take_le' _ _).trans v.pp
  exact (sum_basis_bound _ z).trans (mul_le_mul_of_nonneg_right (by linarith only [y])
    (sq_nonneg _))

theorem sampled {A : Chart} (q : Layout A) (v : Shape D) (e : Match A p D)
    (r : m < D.L) (o : m%2 = D.p) (k : l ≤ m) (n : m ≤ h) (t : h < D.L)
    (b : polynomialOk (dim D) p D.bank.poly = true) (u : Moments (dim D) p m x)
    (a : l = 0 → x 0 = 0) {bs : List Batch}
    (w : ∀ i < dim D, ∀ j < dim D, |err D l h bs i j| ≤ 2^155) :
    (A.margin:ℝ)*energy0 (dim D) p h x + 9/1000*size (dim D) x^2 ≤
      collected A (dim D) p l h x := by
  have z := remove_basis v r o k (by rw [e.parity];exact b) (x:=x) (by rw [e.parity];exact u)
  linarith only [z,discrete x q v e (k.trans n) t a w,sq_nonneg (size (dim D) x)]

end
end SphericalDesigns.Dense.Difference
