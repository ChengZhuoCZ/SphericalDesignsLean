import SphericalDesigns.Bessel.Truncation

/-! Real spherical Bessel columns. The index p counts derivatives with
respect to the Bessel argument, with no factor B. The recurrence is an
identity of functions, including at zero. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 1250000

def K (j p : ℕ) (x : ℝ) := phase j * signProd j p * coef (test j p x) j

lemma prod_next (m p : ℕ) : signProd m (p+1) = signProd m p * signAt (m+p) := by
  rw [signProd,prod_range_succ,signProd]

lemma prod_zero (m : ℕ) : signProd m 0 = 1 := by simp [signProd]

lemma K_zero (j : ℕ) : K j 0 = J j := by
  ext x
  simp only [K,J,←base_eq,prod_zero,mul_one]

theorem K_diff (j p : ℕ) (x : ℝ) : HasDerivAt (K j p) (B*K j (p+1) x) x := by
  have e := ((integral_chain j p _ (continuous_P j) (-1) 1 x).div_const 2).const_mul
    (phase j * signProd j p)
  convert e using 1
  simp only [K,coef,prod,prod_next]
  ring

@[fun_prop] lemma K_cont (j p : ℕ) : Continuous (K j p) :=
  continuous_iff_continuousAt.mpr (fun x => (K_diff j p x).continuousAt)

theorem K_step (j p : ℕ) (x : ℝ) :
    dim j * K j (p+1) x = j * K (j-1) p x - ((j:ℝ)+1) * K (j+1) p x := by
  induction p generalizing x with
  | zero =>
    have eq := (K_diff j 0 x).unique (K_zero j ▸ J_diff j x)
    rw [slope,eq_div_iff (dim_pos _).ne'] at eq
    rw [K_zero,K_zero]
    exact mul_left_cancel₀ B_pos.ne' (by linarith only [eq])
  | succ p ih =>
    have u := (K_diff j (p+1) x).const_mul (dim j)
    have v := ((K_diff (j-1) p x).const_mul (j:ℝ)).sub
      ((K_diff (j+1) p x).const_mul ((j:ℝ)+1))
    have f : (fun z => dim j * K j (p+1) z) =
        (fun z => (j:ℝ)*K (j-1) p z) - (fun z => ((j:ℝ)+1)*K (j+1) p z) := funext ih
    rw [f] at u
    exact mul_left_cancel₀ B_pos.ne' (by linarith only [u.unique v])

lemma congr_signProd {j m : ℕ} (h : sineParity j = sineParity m) (p : ℕ) :
    signProd j p = signProd m p := by
  unfold signProd
  exact prod_congr rfl fun k _ => by simp only [signAt,parity_add,h]

lemma congr_test {j m : ℕ} (h : sineParity j = sineParity m) (p : ℕ) (x : ℝ) :
    test j p x = test m p x := by
  funext z
  simp only [test,parity_add,h]

lemma K_eq {j m : ℕ} (h : sineParity j = sineParity m) (p : ℕ) (x : ℝ) :
    phase j * K j p x = signProd m p * coef (test m p x) j := by
  rw [K,congr_signProd h,congr_test h,←mul_assoc,←mul_assoc,←sq,phase_sq,one_mul]

def expansion (m N : ℕ) (a : ℕ → ℝ) (p : ℕ) (x : ℝ) :=
  ∑ j ∈ active m N, a j * K j p x

def vector (L n : ℕ) (A : ℕ → ℝ) (j : ℕ) :=
  phase j * coefficient (gap L n) L A j

lemma vector_sq (L n : ℕ) (A : ℕ → ℝ) (j : ℕ) :
    vector L n A j ^ 2 = coefficient (gap L n) L A j ^ 2 := by
  rw [vector,mul_pow,phase_sq,one_mul]

lemma expansion_diff (m N : ℕ) (a : ℕ → ℝ) (p : ℕ) (x : ℝ) :
    HasDerivAt (expansion m N a p) (B * expansion m N a (p+1) x) x := by
  have h := HasDerivAt.fun_sum (u:=active m N) fun j _ => (K_diff j p x).const_mul (a j)
  convert h using 1
  rw [expansion,mul_sum]
  exact sum_congr rfl fun j _ => by ring

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}

theorem Spectrum.projection (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (N p : ℕ) (x : ℝ) :
    signProd m p * moment (gap L n) L A (cut (N+1) (test m p x)) =
      expansion m N (vector L n A) p x := by
  let a := coefficient (gap L n) L A
  let f := fun j => signProd m p * coef (test m p x) j
  have e : signProd m p * moment (gap L n) L A (cut (N+1) (test m p x)) =
      ∑ j ∈ range (N+1), a j * f j := by
    rw [cut,apply_series,mul_sum]
    apply sum_congr rfl
    intro j _
    dsimp only [a,f,coefficient]
    ring
  have q : ∑ j ∈ orders m N, a j * f j = ∑ j ∈ range (N+1), a j * f j := by
    apply sum_subset (filter_subset _ _)
    intro j hj hj'
    have ne : sineParity j ≠ sineParity m := fun p => hj' (mem_filter.mpr ⟨hj,p⟩)
    simp only [f,zero_parity (parity_test _ _ _) ne,mul_zero]
  rw [e,← q,show a = coefficient (gap L n) L A from rfl,h.compress g]
  apply sum_congr rfl
  intro j hj
  dsimp only [f,vector]
  rw [← K_eq (mem_active.mp hj).1.2]
  ring

end
end SphericalDesigns.Construction.Bessel
