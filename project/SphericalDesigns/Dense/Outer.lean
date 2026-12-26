import SphericalDesigns.Dense.Shape

/-! Recover an individual signed outer product in every packed row. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 8192
variable {d u b : ℕ} {z : ℤ}

def outer (d b : ℕ) (z : ℤ) (u i : ℕ) : ℤ :=
  field d b z u * field d b z i

lemma offset_access (h : Code d b z) (r : b ≤ 94) (m : u < d) :
    (bits (256*u) (Dense.stripe d + z : ℤ).toNat : ℤ) = 2^112 + field d b z u ∧
    (bits (256*u) (Dense.stripe d + -z : ℤ).toNat : ℤ) = 2^112 - field d b z u := by
  have q (i : ℕ) : |field d b z i| < 2^112 :=
    (field_bound ..).trans_lt ((pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 2) r).trans_lt
      (by norm_num))
  constructor
  · conv_lhs => rw [h.eq (by omega)]
    exact bits_offset (fun j _ => q j) m
  · have e : -z = zword 256 d (fun i => -field d b z i) := by
      simpa only [neg_one_mul] using congrArg ((-1:ℤ)* ·) (h.eq (by omega)) |>.trans
        (zsmul 256 d (-1) (field d b z))
    rw [e,bits_offset (fun j _ => by rw [abs_neg]; exact q j) m,sub_eq_add_neg]

lemma row_cons (p : Duo) (s : List Duo) (u : ℕ) :
    row (p::s) u = ((bits (256*u+64) p.1:ℤ)-2^112)*p.2 + row s u := by
  change ((bits (256*u+64) p.1*p.2 + product s (256*u):ℕ):ℤ) -
    (((p.2+mass s) <<< 112:ℕ):ℤ) =
    _ + ((product s (256*u):ℤ)-((mass s <<< 112:ℕ):ℤ))
  rw [Nat.shiftLeft_eq,Nat.shiftLeft_eq]
  push_cast
  ring

lemma row_pair (s : List Duo) (w : ℤ) (h : Code d b z) (r : b ≤ 94) (m : u < d) :
    row (pair d z w::s) u = w * field d b z u * z + row s u := by
  rw [row_cons,pair]
  simp only [tagged_eq,Int.natCast_natAbs]
  by_cases a : w*z < 0
  · rw [if_pos a,abs_of_neg a,(offset_access h r m).2];ring
  · rw [if_neg a,abs_of_nonneg (not_lt.mp a),(offset_access h r m).1];ring

lemma packed_outer (w : ℤ) (h : Code d b z) (r : b ≤ 94) (u : ℕ) :
    w * field d b z u * z = zword 256 d (fun i => w * outer d b z u i) := by
  conv_lhs => arg 2;rw [h.eq (by omega)]
  rw [zsmul]
  apply zcongr
  intro i _
  rw [outer,mul_assoc]

lemma row_insert (s : List Duo) (w : ℤ) (h : Code d b z) (r : b ≤ 94) (m : u < d) :
    row (deduct d z w s) u = zword 256 d (fun i => w * outer d b z u i) + row s u := by
  rw [←packed_outer w h r,deduct]
  split
  · subst w;simp
  · exact row_pair s w h r m

lemma row_empty (u : ℕ) : row [] u = 0 := by
  rfl

lemma row_append (s t : List Duo) (u : ℕ) :
    row (s++t) u = row s u + row t u := by
  induction s with
  | nil => rw [List.nil_append,row_empty,zero_add]
  | cons p s ih => rw [List.cons_append,row_cons,ih,row_cons,add_assoc]

def basis (d : ℕ) (P : List ℤ) (u i : ℕ) : ℤ :=
  (P.map fun z => exponentP * outer d 83 z u i).sum

lemma basis_append (d : ℕ) (P Q : List ℤ) (u i : ℕ) :
    basis d (P++Q) u i = basis d P u i + basis d Q u i := by simp [basis]

lemma row_poly (P : List ℤ) (h : ∀ y ∈ P, Code d 83 y) (m : u < d) :
    row (P.map fun y => pair d y exponentP) u = zword 256 d (basis d P u) := by
  induction P with
  | nil => simp [row_empty,zword,basis]
  | cons y ys ih =>
    simp only [List.forall_mem_cons] at h
    rw [List.map_cons,row_pair _ _ h.1 (by decide) m,packed_outer _ h.1 (by decide),
      ih h.2,zadd]
    exact zcongr fun i _ => by simp [basis]

lemma one_digit (p : 0 < d) (m : u < d) :
    row [pair d one 1000] u =
      zword 256 d (fun i => if u=0 ∧ i=0 then 1000*(one*one) else 0) := by
  let f : Column := fun i => if i=0 then 2^82 else 0
  have e : one = zword 256 d f := by
    rw [← single_digit p 82]
    unfold ident one
    decide +kernel
  have w := bits_offset (f:=f) (fun i _ => by unfold f;split <;> norm_num) m
  rw [←e] at w
  rw [row_cons,row_empty,add_zero,pair]
  simp only [tagged_eq,Int.natCast_natAbs,if_neg (by norm_num [one] : ¬(1000:ℤ)*one<0),
    abs_of_nonneg (by norm_num [one] : 0 ≤ (1000:ℤ)*one),w,add_sub_cancel_left]
  conv_lhs => arg 2;arg 2;rw [e]
  rw [zsmul,zsmul]
  apply zcongr;intro i _
  unfold f one
  split_ifs <;> omega

end
end SphericalDesigns.Dense
