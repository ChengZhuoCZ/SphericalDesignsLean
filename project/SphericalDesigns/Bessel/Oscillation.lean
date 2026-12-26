import SphericalDesigns.Bessel.Projection

/-! The real spherical Bessel functions evaluated at Bx. Their squared
masses are the Legendre masses of the cosine and sine waves combined. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 1000000

def base (m : ℕ) (x z : ℝ) := wave (sineParity m) (B*x*z)
def phase (j : ℕ) := signProd 1 j
def J (j : ℕ) (x : ℝ) := phase j * coef (base j x) j
def mass (j : ℕ) (x : ℝ) := dim j * J j x ^ 2
def tail (n : ℕ) (x : ℝ) := 1 - ∑ j ∈ range n, mass j x

lemma base_eq (m : ℕ) (x : ℝ) : base m x = test m 0 x := by
  ext z
  simp [base,test]

@[fun_prop] lemma base_cont (m : ℕ) (x : ℝ) : Continuous (base m x) :=
  base_eq m x ▸ test_cont _ _ _

lemma phase_zero : phase 0 = 1 := by simp [phase,signProd]

lemma phase_sq (j : ℕ) : phase j ^ 2 = 1 := by
  rw [←sq_abs,phase,signProd_norm,one_pow]

lemma phase_succ (j : ℕ) : phase (j+1) = - signAt j * phase j := by
  rw [phase,signProd,prod_range_succ,add_comm 1 j,signAt,sineParity,phase,signProd,signAt]
  cases sineParity j <;> simp

lemma phase_next (j : ℕ) : signAt (j+1)*phase (j+1) = phase j := by
  rw [phase_succ,signAt,sineParity,signAt]
  cases sineParity j <;> simp

lemma zero_parity {m j : ℕ} {f : ℝ → ℝ} (a : ∀ z, f (-z) = sign m * f z)
    (ne : sineParity j ≠ sineParity m) : coef f j = 0 := by
  have q : sign j * sign m = -1 := by
    unfold sign
    cases e : sineParity j <;> cases h : sineParity m <;> simp_all
  have p (z : ℝ) : P j (-z) * f (-z) = -(P j z * f z) := by
    rw [parity_P,a]
    linarith only [congrArg (fun x => x*(P j z*f z)) q]
  have e := intervalIntegral.integral_comp_sub_left (fun z => P j z*f z)
    (a:=-1) (b:=1) 0
  simp only [zero_sub,p,neg_neg,intervalIntegral.integral_neg] at e
  unfold coef prod
  linarith only [e]

lemma mass_pair (m j : ℕ) (x : ℝ) :
    dim j * coef (base m x) j ^ 2 + dim j * coef (base (m+1) x) j ^ 2 = mass j x := by
  rw [mass,J,mul_pow,phase_sq,one_mul]
  by_cases h : sineParity j = sineParity m
  · have a : sineParity j ≠ sineParity (m+1) := by
      rw [sineParity,h]
      cases sineParity m <;> decide
    have b : base m x = base j x := by unfold base; rw [h]
    rw [base_eq (m+1),zero_parity (parity_test _ _ _) a,b]
    ring
  · have a : sineParity j = sineParity (m+1) := by
      rw [sineParity]
      cases e : sineParity j <;> cases q : sineParity m <;> simp_all
    have b : base (m+1) x = base j x := by unfold base; rw [a]
    rw [base_eq m,zero_parity (parity_test _ _ _) h,b]
    ring

lemma pair_norm (m : ℕ) (x : ℝ) :
    prod (base m x) (base m x) + prod (base (m+1) x) (base (m+1) x) = 2 := by
  unfold prod
  rw [← intervalIntegral.integral_add (((base_cont ..).mul (base_cont ..)).intervalIntegrable ..)
    (((base_cont ..).mul (base_cont ..)).intervalIntegrable ..)]
  have h (z) : base m x z * base m x z + base (m+1) x z * base (m+1) x z = 1 := by
    simp only [base,sineParity,← sq]
    cases sineParity m
    · exact cos_sq_add_sin_sq _
    · exact sin_sq_add_cos_sq _
  simp_rw [h]
  norm_num

lemma tail_eq (n m : ℕ) (x : ℝ) :
    tail n x = err n (base m x) + err n (base (m+1) x) := by
  rw [err_eq n (base_cont ..),err_eq n (base_cont ..),sub_add_sub_comm,
    ←add_div,pair_norm,←sum_add_distrib]
  simp_rw [mass_pair]
  norm_num [tail]

lemma tail_pos (n : ℕ) (x : ℝ) : 0 ≤ tail n x := by
  rw [tail_eq n 0]
  exact add_nonneg (err_pos ..) (err_pos ..)

lemma tail_step (n : ℕ) (x : ℝ) : tail (n+1) x = tail n x - mass n x := by
  rw [tail,tail,sum_range_succ,sub_add_eq_sub_sub]

lemma mass_le (n : ℕ) (x : ℝ) : mass n x ≤ tail n x :=
  sub_nonneg.mp ((tail_step n x) ▸ tail_pos (n+1) x)

lemma mass_pos (n : ℕ) (x : ℝ) : 0 ≤ mass n x := mul_nonneg (dim_pos n).le (sq_nonneg _)

lemma tail_mono {n k : ℕ} (p : k ≤ n) (x : ℝ) : tail n x ≤ tail k x := by
  exact sub_le_sub_left (sum_le_sum_of_subset_of_nonneg (range_mono p)
    (fun j _ _ => mass_pos j x)) _

lemma zero_mass : mass 0 0 = 1 := by
  norm_num [mass,J,coef,phase_zero,prod,base,sineParity,wave,dim]

lemma origin_tail (n : ℕ) : tail (n+1) 0 = 0 := by
  apply le_antisymm _ (tail_pos ..)
  refine (tail_mono (show 1 ≤ n+1 by omega) _).trans_eq ?_
  simp [tail,zero_mass]

lemma err_bound (n m : ℕ) (x : ℝ) : err n (base m x) ≤ tail n x := by
  rw [tail_eq n m]
  exact le_add_of_nonneg_right (err_pos ..)

lemma higher_bound (n m p : ℕ) (x : ℝ) : err (n+p) (test m p x) ≤ tail n x := by
  induction p generalizing m with
  | zero => rw [Nat.add_zero,←base_eq]; exact err_bound ..
  | succ p ih =>
    have e : test m (p+1) x = up (test (m+1) p x) := by
      ext z
      rw [test,up,test,pow_succ',show m+1+p=m+(p+1) by omega,mul_assoc]
    rw [e,←Nat.add_assoc]
    exact (err_up _ (test_cont ..)).trans (ih _)

end
end SphericalDesigns.Construction.Bessel
