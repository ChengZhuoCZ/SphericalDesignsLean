import SphericalDesigns.Dense.Ledger

/-! Bound each term of the unencoded matrix. In particular, we use
the size of the penalty times q, not separate global maxima. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

def Priced (a : Prices) : Prop := |a.big| ≤ 2^30 ∧ |a.small| ≤ 2^30 ∧
  |a.good| ≤ 2^30 ∧ |a.weak| ≤ 2^30 ∧ |a.bad| ≤ 2^30 ∧ |a.loss| ≤ 2^30

variable {q m u i d l h : ℕ} {D : Data} {g : Site}

lemma penalty_bound (p : 13 ≤ q) (t : q < 2048) (e : m ≤ 999) :
    |(-10000:ℤ) * ((max 1 ((2*m+q)/(2*q)-1) : ℕ):ℤ)^2 * q| ≤ 2^30 := by
  let k := max 1 ((2*m+q)/(2*q)-1)
  change |(-10000:ℤ)*(k:ℤ)^2*q| ≤ 2^30
  have r : k^2*q ≤ 80000 := by
    by_cases s : (2*m+q)/(2*q) ≤ 2
    · rw [show k=1 by unfold k;omega,one_pow,one_mul];omega
    have w := Nat.div_mul_le_self (2*m+q) (2*q)
    have u : (2*m+q)/(2*q) = k+1 := by unfold k;omega
    rw [u,add_mul,one_mul,←mul_assoc,mul_comm k, mul_assoc] at w
    have a : k*q ≤ 1000 := by omega
    have b : k ≤ 80 := by nlinarith [Nat.mul_le_mul_left k p]
    rw [sq,mul_assoc]; exact Nat.mul_le_mul b a
  rw [abs_mul,abs_mul,abs_neg,abs_of_pos (by norm_num : (0:ℤ)<10000),
    abs_of_nonneg (sq_nonneg _),abs_of_nonneg (Int.natCast_nonneg _),mul_assoc]
  have a : (k:ℤ)^2*q ≤ 80000 := by exact_mod_cast r
  norm_num;linarith

lemma priced (p : 13 ≤ q) (t : q < 2048) (e : m ≤ 999) : Priced (price q m) := by
  have r := penalty_bound p t e
  have v : (q:ℤ) ≤ 2048 := by omega
  have w : 0 ≤ (q:ℤ) := by omega
  unfold price
  simp only
  split_ifs <;> first | exact ⟨r,r,by norm_num,by norm_num,r,r⟩ | (simp only [Priced,abs_le]; omega)

lemma sum_le_length {α : Type*} (l : List α) (f : α → ℤ) (B : ℤ)
    (b : ∀ a ∈ l, |f a| ≤ B) : |(l.map f).sum| ≤ (l.length:ℤ)*B := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons,List.sum_cons,List.length_cons]
    push_cast
    exact (abs_add_le ..).trans ((add_le_add (b _ (by simp))
      (ih (fun x h => b x (List.mem_cons_of_mem _ h)))).trans_eq (by ring))

lemma outer_bound (d b : ℕ) (z : ℤ) (u i : ℕ) : |outer d b z u i| ≤ 2^b*2^b := by
  rw [outer,abs_mul]
  exact mul_le_mul (field_bound ..) (field_bound ..) (abs_nonneg _) (by positivity)

lemma pair_bound {a b : ℤ} (f : |a| ≤ 2^30) (h : |b| ≤ 2^30) (x y : ℤ) :
    |a * outer d 94 x u i + b * outer d 94 y u i| ≤ 2^219 := by
  apply (abs_add_le ..).trans
  rw [abs_mul,abs_mul]
  exact (add_le_add (mul_le_mul f (outer_bound ..) (abs_nonneg _) (by norm_num))
    (mul_le_mul h (outer_bound ..) (abs_nonneg _) (by norm_num))).trans (by norm_num)

lemma sum_sites_bound (s : Shape D) (m : h ≤ 999) (u i : ℕ) :
    let A := fun T => collectSites (dim D) T D.bank.groups (some h) u i
    |A V| ≤ 2^228 ∧ |A H| ≤ 2^228 ∧ |A J| ≤ 2^228 := by
  have step (T : ℕ → Site → Prices → Square)
      (b : ∀ g a, Priced a → |T (dim D) g a u i| ≤ 2^219) :
      |collectSites (dim D) T D.bank.groups (some h) u i| ≤ 2^228 := by
    have j : (D.bank.groups.length:ℤ) ≤ 271 := by exact_mod_cast s.groups
    exact (sum_le_length _ _ _ (fun x t => b x _
      (priced (s.small x t).low (s.small x t).high m))).trans
        ((mul_le_mul_of_nonneg_right j (by norm_num : (0:ℤ) ≤ 2^219)).trans (by norm_num))
  exact ⟨step V (fun _ _ a => pair_bound a.1 a.2.1 _ _),
    step H (fun _ _ a => pair_bound a.2.2.1 a.2.2.2.1 _ _),
    step J (fun _ _ a => pair_bound a.2.2.2.2.1 a.2.2.2.2.2 _ _)⟩

lemma charge_bound (s : Small d g) (r : D.L ≤ 999) (l h : ℕ) :
    |charge D.L l h g| ≤ 2^62 := by
  unfold charge
  split
  next t =>
    obtain ⟨_,_,_,k⟩ := t
    have w := s.wt
    have a : D.L^2 ≤ 1000000 := (Nat.pow_le_pow_left r 2).trans (by decide)
    have b := Nat.pow_le_pow_left k.le 2
    have e : 800*D.L^2*g.q^2*g.w ≤ (2:ℕ)^62 :=
      (Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul_left 800 a) b) w).trans (by decide)
    rw [abs_mul,abs_mul,abs_mul,abs_neg,abs_of_pos (by norm_num : (0:ℤ)<800),
      abs_of_nonneg (sq_nonneg _),abs_of_nonneg (sq_nonneg _),abs_of_nonneg (Int.natCast_nonneg _)]
    exact_mod_cast e
  · norm_num

lemma fees_bound (s : Shape D) (l h u i : ℕ) : |accF D l h u i| ≤ 2^240 := by
  have z (g) (p : g ∈ D.bank.groups) : |F (dim D) D.L l h g u i| ≤ 2^230 := by
    rw [F,abs_mul]
    exact (mul_le_mul (charge_bound (s.small g p) s.high _ _) (outer_bound ..)
      (abs_nonneg _) (by norm_num)).trans (by norm_num)
  have j : (D.bank.groups.length:ℤ) ≤ 271 := by exact_mod_cast s.groups
  have k := (sum_le_length _ _ _ z).trans (mul_le_mul_of_nonneg_right j (by norm_num))
  rw [accF,fees]
  exact (abs_add_le ..).trans ((add_le_add k le_rfl).trans (by split <;> norm_num [one]))

end
end SphericalDesigns.Dense
