import SphericalDesigns.Dense.Bounds

/-! The scalar entry checked in a step. The compulsory diagonal term is
2^168. All other discrepancies may be signed and have size at most 2^155. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 2700000
set_option maxRecDepth 8192

def mat (D : Data) (l h u i : ℕ) : ℤ :=
  accV D (l/2) (some h) u i + accH D (some h) u i * (l:ℤ)^2 +
    accJ D (some h) u i * (h:ℤ)^2 + accF D l h u i -
    vert D.p u i * D.margin - horiz D.p u i * D.margin * (h:ℤ)^2

def err (D : Data) (l h : ℕ) (bs : List Batch) (u i : ℕ) :=
  mat D l h u i - gram (columns bs) u i * 1048576 -
    (if i=u then (2:ℤ)^168 else 0)

variable {D : Data} {l h u i : ℕ} {bs : List Batch}

lemma poly_bound (s : Shape D) (l u i : ℕ) :
    |basis (dim D) (D.bank.poly.take (l/2)) u i| ≤ 2^252 := by
  have j : ((D.bank.poly.take (l/2)).length:ℤ) ≤ 512 := by
    exact_mod_cast (List.length_take_le' _ _).trans s.pp
  refine (sum_le_length _ _ (2^243) ?_).trans
    ((mul_le_mul_of_nonneg_right j (by norm_num)).trans (by norm_num))
  intro _ _
  rw [abs_mul]
  exact (mul_le_mul_of_nonneg_left (outer_bound ..) (abs_nonneg exponentP)).trans
    (by norm_num [exponentP])

lemma mid_bound (s : Shape D) (u i : ℕ) : |M D u i| ≤ 2^185 := by
  have w : |100*(D.mid:ℤ)| ≤ 2^19 := by have := s.mid;rw [abs_le];omega
  rw [M,abs_mul]
  exact (mul_le_mul w (outer_bound ..) (abs_nonneg _) (by norm_num)).trans (by norm_num)

lemma mat_bound (s : Shape D) (m : l ≤ h) (t : h ≤ 999) (a : u < dim D) (b : i < dim D) :
    |mat D l h u i| ≤ 2^253 := by
  obtain ⟨v,w,j⟩ := sum_sites_bound s t u i
  have v1 : |accV D (l/2) (some h) u i| ≤ 2^228+2^252 :=
    (abs_add_le ..).trans (add_le_add v (poly_bound s _ _ _))
  have w1 : |accH D (some h) u i| ≤ 2^228+2^185 :=
    (abs_add_le ..).trans (add_le_add w (mid_bound s _ _))
  have j1 : |accJ D (some h) u i| ≤ 2^228 := j
  have a1 : |(l:ℤ)^2| ≤ 2^20 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact_mod_cast (Nat.pow_le_pow_left (m.trans t) 2).trans (by decide : (999:ℕ)^2 ≤ 2^20)
  have b1 : |(h:ℤ)^2| ≤ 2^20 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact_mod_cast (Nat.pow_le_pow_left t 2).trans (by decide : (999:ℕ)^2 ≤ 2^20)
  have r1 : |(D.margin:ℤ)| ≤ 2^18 := by
    rw [abs_of_nonneg (Int.natCast_nonneg _)]
    exact_mod_cast s.mag
  obtain ⟨x,y⟩ := ref_bound s.bit (a.trans_le s.width.2) (b.trans_le s.width.2)
  have mul {x y X Y : ℤ} (f : |x| ≤ X) (g : |y| ≤ Y) : |x*y| ≤ X*Y := by
    rw [abs_mul]
    exact mul_le_mul f g (abs_nonneg _) ((abs_nonneg _).trans f)
  have add {x y X Y : ℤ} (f : |x| ≤ X) (g : |y| ≤ Y) : |x+y| ≤ X+Y :=
    (abs_add_le ..).trans (add_le_add f g)
  have sub {x y X Y : ℤ} (f : |x| ≤ X) (g : |y| ≤ Y) : |x-y| ≤ X+Y :=
    (abs_sub ..).trans (add_le_add f g)
  exact (sub (sub (add (add (add v1 (mul w1 a1)) (mul j1 b1))
    (fees_bound s l h u i)) (mul x r1)) (mul (mul y r1) b1)).trans (by norm_num)

lemma err_bound (s : Shape D) (m : l ≤ h) (t : h ≤ 999) (a : u < dim D)
    (f : factorFit (dim D) bs = true) (i : ℕ) (b : i < dim D) :
    |err D l h bs u i| + 2^155 < 2^256 := by
  have k : |gram (columns bs) u i * 1048576| ≤ 2^253 := by
    rw [abs_mul]
    exact (mul_le_mul_of_nonneg_right (gram_bound f _ _) (abs_nonneg _)).trans (by norm_num)
  have j : |if i=u then (2:ℤ)^168 else 0| ≤ 2^168 := by split <;> norm_num
  have p : |err D l h bs u i| ≤ (2^253+2^253)+2^168 :=
    (abs_sub ..).trans (add_le_add ((abs_sub ..).trans
      (add_le_add (mat_bound s m t a b) k)) j)
  exact (add_le_add p le_rfl).trans_lt (by norm_num)

theorem verify_spec {p : Plan} (s : Shape D) (a : u < dim D)
    (m : p.lo ≤ p.hi) (t : p.hi ≤ 999) (f : factorFit (dim D) p.factor = true)
    (e : row p.change.fee u = zword 256 (dim D) (accF D p.lo p.hi u))
    (v : verify (dim D) u (base integralTable D u)
      (ledger D (p.lo/2) (some p.hi) u) p = true) :
    ∀ i < dim D, |err D p.lo p.hi p.factor u i| ≤ 2^155 := by
  have it : Code (dim D) 155 (zword 256 (dim D) (err D p.lo p.hi p.factor u)) := by
    have g (n : ℕ) : (Nat.mul n n:ℤ) = (n:ℤ)^2 := by
      change ((n*n:ℕ):ℤ) = _;rw [Nat.cast_mul,sq]
    simp only [verify,matRow,base_eq s a,ledger,e,g,factor_eq (Bool.and_eq_true _ _ |>.mp f).1,
      single_digit a,times,zadd,zsub] at v
    exact v
  exact fun _ b => it.bound (by decide) (err_bound s m t a f) b

end
end SphericalDesigns.Dense
