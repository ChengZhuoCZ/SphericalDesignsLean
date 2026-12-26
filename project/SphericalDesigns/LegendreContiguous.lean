import SphericalDesigns.KernelJets
import Mathlib.Algebra.Polynomial.Taylor
namespace SphericalDesigns.Polar
open Polynomial
open scoped Polynomial
noncomputable section
def jat (n j : ℕ) : ℂ := (derivative^[j] (legendre n)).eval 1

lemma jat_past {n j : ℕ} (hj : n < j) : jat n j = 0 := by
  simp [jat, legendre_jet, Nat.choose_eq_zero_of_lt hj]

/-- Integral-order jet in factorial form, expressed without truncated degree
subtraction: degree is b+k and derivative order is k. -/
lemma jat_factor (b k : ℕ) :
    jat (b+k) k = ((b+k+k).factorial:ℂ) /
      (2^k * (k.factorial:ℂ) * (b.factorial:ℂ)) := by
  rw [jat,legendre_jet]
  have h₁ := Nat.choose_mul_factorial_mul_factorial (n:=b+k) (k:=k) (by omega)
  have h₂ := Nat.choose_mul_factorial_mul_factorial (n:=b+k+k) (k:=b+k) (by omega)
  rw [show b+k-k=b by omega] at h₁
  rw [show b+k+k-(b+k)=k by omega] at h₂
  have e₁ : ((b+k).choose k:ℂ)*(k.factorial:ℂ)*(b.factorial:ℂ)=(b+k).factorial := by exact_mod_cast h₁
  have e₂ : ((b+k+k).choose (b+k):ℂ)*((b+k).factorial:ℂ)*(k.factorial:ℂ)=(b+k+k).factorial := by exact_mod_cast h₂
  have bne : (b.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have kne : (k.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  field_simp
  linear_combination ((b+k+k).choose (b+k):ℂ)*(k.factorial:ℂ)*e₁ + e₂

lemma jet_up (n k : ℕ) :
    (2*(k+1:ℂ))*jat (n+1) (k+1) = (n+k+1:ℂ)*(n+k+2)*jat n k := by
  by_cases hk : k≤n
  · obtain ⟨b,rfl⟩ := Nat.exists_eq_add_of_le' hk
    rw [show b+k+1=b+(k+1) by omega,jat_factor,jat_factor]
    rw [show b+(k+1)+(k+1)=(b+k+k+1)+1 by omega,Nat.factorial_succ, Nat.factorial_succ (b+k+k),
      Nat.factorial_succ k,pow_succ]
    have bk : ((b:ℂ)+1)≠0 := by exact_mod_cast Nat.succ_ne_zero b
    have bkl : ((b:ℂ)+1+1)≠0 := by exact_mod_cast Nat.succ_ne_zero (b+1)
    have bk2 : ((b:ℂ)+2)≠0 := by exact_mod_cast Nat.succ_ne_zero (b+1)
    have bkf : (b.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have kkf : (k.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have kk : ((k:ℂ)+1)≠0 := by exact_mod_cast Nat.succ_ne_zero k
    push_cast;field_simp [bk,bkl,bk2,bkf,kkf,kk];ring
  · rw [jat_past (by omega),jat_past (by omega)];ring

lemma jet_same (n k : ℕ) :
    (2*(k+1:ℂ))*jat n (k+1) = (n-k:ℂ)*(n+k+1)*jat n k := by
  by_cases hk : k<n
  · obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le' hk
    have hn : n=b+(k+1) := hb
    subst n
    rw [jat_factor,show b+(k+1)=(b+1)+k by omega,jat_factor]
    rw [show b+1+k+k.succ=((b+1)+k+k)+1 by omega,Nat.factorial_succ ((b+1)+k+k),
      Nat.factorial_succ b, Nat.factorial_succ k,pow_succ]
    have bk : ((b:ℂ)+1)≠0 := by exact_mod_cast Nat.succ_ne_zero b
    have bkl : ((b:ℂ)+1+1)≠0 := by exact_mod_cast Nat.succ_ne_zero (b+1)
    have bk2 : ((b:ℂ)+2)≠0 := by exact_mod_cast Nat.succ_ne_zero (b+1)
    have bkf : (b.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have kkf : (k.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have kk : ((k:ℂ)+1)≠0 := by exact_mod_cast Nat.succ_ne_zero k
    push_cast;field_simp [bk,bkl,bk2,bkf,kkf,kk];ring
  · rcases eq_or_lt_of_le (Nat.le_of_not_gt hk) with rfl|hx
    · rw [jat_past (by omega)];ring
    · rw [jat_past (by omega),jat_past hx];ring

lemma jet_down (n k : ℕ) :
    (2*(k+1:ℂ))*jat n (k+1) = ((n+1:ℂ)-k)*((n:ℂ)-k)*jat (n+1) k := by
  by_cases hk : k<n
  · obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le' hk
    have hn : n=b+(k+1) := hb
    subst n
    rw [jat_factor,show b+(k+1)+1=(b+2)+k by omega,jat_factor]
    rw [show b+(k+1)+(k+1)=b+2+k+k by omega,Nat.factorial_succ (b+1),
      Nat.factorial_succ b,Nat.factorial_succ k,pow_succ]
    have bk : ((b:ℂ)+1)≠0 := by exact_mod_cast Nat.succ_ne_zero b
    have bkl : ((b:ℂ)+1+1)≠0 := by exact_mod_cast Nat.succ_ne_zero (b+1)
    have bk2 : ((b:ℂ)+2)≠0 := by exact_mod_cast Nat.succ_ne_zero (b+1)
    have bkf : (b.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have kkf : (k.factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have kk : ((k:ℂ)+1)≠0 := by exact_mod_cast Nat.succ_ne_zero k
    push_cast;field_simp [bk,bkl,bk2,bkf,kkf,kk];ring
  · by_cases hn : k=n
    · subst k; rw [jat_past (by omega)];ring
    · by_cases hn' : k=n+1
      · subst k;rw [jat_past (by omega)];push_cast;ring
      · rw [jat_past (by omega),jat_past (by omega)];ring


lemma jet_mix (n d m k : ℕ) (hk : d+1=m+k) :
    ((n:ℂ)+2-m)*jat (n+2) (d+1) + ((n:ℂ)+1+m)*jat n (d+1) =
      (2*((n:ℂ)+1)+1)*(jat (n+1) (d+1) + k*jat (n+1) d) := by
  have hu := jet_up (n+1) d
  have hs := jet_same (n+1) d
  have hd := jet_down n d
  push_cast at hu hs hd
  have ed : (d:ℂ)+1=(m:ℂ)+k := by exact_mod_cast hk
  have ed' : (d:ℂ)=(m:ℂ)+k-1 := by linear_combination ed
  have hn : 2*((d:ℂ)+1) ≠ 0 := mul_ne_zero (by norm_num) (by exact_mod_cast Nat.succ_ne_zero d)
  apply mul_left_cancel₀ hn
  rw [ed'] at hu hs hd ⊢
  linear_combination ((n:ℂ)+2-m)*hu + ((n:ℂ)+1+m)*hd - (2*((n:ℂ)+1)+1)*hs

lemma jet_ext {p q : ℂ[X]} (h : ∀ k, (derivative^[k] p).eval 1 = (derivative^[k] q).eval 1) :
    p=q := by
  apply taylor_injective (1:ℂ)
  ext k
  rw [taylor_coeff,taylor_coeff]
  have hh := h k
  rw [←factorial_smul_hasseDeriv] at hh
  change (k.factorial • (hasseDeriv k) p).eval 1 = (k.factorial • (hasseDeriv k) q).eval 1 at hh
  simp only [nsmul_eq_mul,eval_mul,eval_natCast] at hh
  exact mul_left_cancel₀ (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k)) hh

lemma derivX_succ (p : ℂ[X]) (j : ℕ) :
    derivative^[j+1] (X*p) = X*(derivative^[j+1] p) + C (j+1:ℂ)*(derivative^[j] p) := by
  induction j with
  | zero => simp [derivative_mul,add_comm]
  | succ j ih =>
    rw [Function.iterate_succ_apply' derivative (j+1) (X*p), ih,derivative_add,derivative_mul,
      derivative_X,one_mul,derivative_C_mul]
    simp only [←Function.iterate_succ_apply',Nat.cast_succ,map_add,map_one]
    ring

def legD (m n : ℕ) : ℂ[X] := derivative^[m] (legendre n)

lemma eval_legD (n m k : ℕ) : (derivative^[k] (legD m n)).eval 1 = jat n (m+k) := by
  rw [legD,jat,Nat.add_comm m k,Function.iterate_add_apply]

/-- Full ordinary-derivative form of Bonnet's associated Legendre recurrence,
uniformly in degree and order, without an assumed recurrence proposition.
This supplies the polynomial (unnormalized) origin of the certificate waves. -/
theorem associated_bonnet (n m : ℕ) :
    C ((n:ℂ)+2-m)*legD m (n+2) =
      C (2*((n:ℂ)+1)+1)*(X*legD m (n+1)) - C ((n:ℂ)+1+m)*legD m n := by
  apply jet_ext
  intro k
  rw [iterate_derivative_C_mul,iterate_derivative_sub,iterate_derivative_C_mul,iterate_derivative_C_mul]
  simp only [eval_mul,eval_sub,eval_C,eval_legD]
  cases k with
  | zero =>
    simp only [Function.iterate_zero_apply,eval_mul,eval_X,one_mul,Nat.add_zero]
    change _ = _ * jat (n+1) m - _
    cases m with
    | zero => simp [jat,legendre_at_one];ring
    | succ d =>
      have hh := jet_mix n d (d+1) 0 (by omega)
      simp only [Nat.cast_zero,zero_mul,add_zero] at hh
      linear_combination hh
  | succ j =>
    rw [derivX_succ]
    simp only [eval_add,eval_mul,eval_C,eval_X,one_mul,eval_legD]
    have hh := jet_mix n (m+j) m (j+1) (by omega)
    simpa only [Nat.add_assoc,Nat.cast_succ] using eq_sub_of_add_eq hh

end
end SphericalDesigns.Polar
