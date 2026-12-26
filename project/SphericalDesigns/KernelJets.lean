import SphericalDesigns.Legendre
import Mathlib.Data.Nat.Choose.Cast
namespace SphericalDesigns.Polar
open Polynomial
open scoped Polynomial
noncomputable section

lemma iterate_deriv_affine (p : ℂ[X]) (a b : ℂ) (j : ℕ) :
    (derivative^[j] (p.comp (C a*X+C b))) =
      C (a^j) * (derivative^[j] p).comp (C a*X+C b) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,derivative_C_mul,
      derivative_comp]
    simp only [derivative_add,derivative_C_mul_X,derivative_C,add_zero,pow_succ,map_mul]
    ring

/-- Endpoint jet of the *actual* normalized Legendre polynomial. At j>n the
binomial coefficient makes the statement zero without requiring a side condition. -/
theorem legendre_jet (n j : ℕ) :
    (derivative^[j] (legendre n)).eval 1 =
      (j.factorial:ℂ) * n.choose j * (n+j).choose n / 2^j := by
  unfold legendre
  rw [iterate_deriv_affine,eval_mul,eval_C,eval_comp]
  norm_num only [eval_add,eval_mul,eval_C,eval_X,mul_one, neg_div, neg_add_cancel]
  rw [←coeff_zero_eq_eval_zero,coeff_iterate_derivative,zero_add,coeff_map,
    coeff_shiftedLegendre]
  simp only [Nat.descFactorial_self,nsmul_eq_mul,Int.coe_castRingHom]
  push_cast
  rw [←neg_div, div_pow]
  have h : (-1:ℂ)^j * (-1:ℂ)^j = 1 := by
    rw [←mul_pow]; norm_num
  field_simp
  linear_combination ((j.factorial:ℂ)*n.choose j*(n+j).choose n)*h

theorem legendre_jet_one (n : ℕ) :
    (derivative (legendre n)).eval 1 = (n:ℂ)*(n+1)/2 := by
  simpa [Nat.choose_symm_add (a:=n) (b:=1)] using legendre_jet n 1

theorem legendre_jet_two (n : ℕ) :
    (derivative (derivative (legendre n))).eval 1 =
      (n:ℂ)*(n-1)*(n+1)*(n+2)/8 := by
  have h := legendre_jet n 2
  rw [Nat.choose_symm_add (a:=n) (b:=2), Nat.cast_choose_two, Nat.cast_choose_two] at h
  norm_num [Nat.factorial,Function.iterate_succ_apply'] at h
  convert h using 1 <;> ring
end
end SphericalDesigns.Polar
