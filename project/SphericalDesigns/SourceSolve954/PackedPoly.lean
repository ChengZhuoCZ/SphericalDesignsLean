import SphericalDesigns.SourceSolve954.PolynomialDigits
namespace SphericalDesigns.Construction.ExactWordConvolution
open Polynomial Finset
noncomputable section
set_option maxHeartbeats 900000
/-- Each word specifies its coefficients by integer division in ordinary logical arithmetic. -/
def unsigned (B P i:ℕ):ℕ:=P/B^i%B
def signed (B P i:ℕ):ℤ:=(unsigned B P i:ℤ)-(B/2:ℕ)
def zeroOffset(B n:ℕ):ℤ:=∑i∈range n,(B/2:ℕ)*(B:ℤ)^i
theorem telescope (B P n:ℕ): (∑i∈range n,unsigned B P i*B^i)+P/B^n*B^n=P:=by
 induction n with
 | zero=>simp
 | succ n ih=>
  rw[sum_range_succ,pow_succ,←Nat.div_div_eq_div_mul]
  have h:=congrArg (fun z:ℕ=>z*B^n) (Nat.mod_add_div (P/B^n) B)
  calc
   _ = (∑i∈range n,unsigned B P i*B^i)+((P/B^n%B)+B*(P/B^n/B))*B^n:=by unfold unsigned;ring
   _ = _:=by rw[Nat.mod_add_div,ih]
theorem evalWord {B P n:ℕ}(fit:P<B^n):
 (vec n (signed B P)).eval (B:ℤ)=(P:ℤ)-zeroOffset B n:=by
 have t:=telescope B P n
 rw[Nat.div_eq_of_lt fit,zero_mul,add_zero] at t
 have e:(∑i∈range n,(unsigned B P i:ℤ)*(B:ℤ)^i)=(P:ℤ):=by exact_mod_cast t
 rw[eval_vec,←e,zeroOffset,←sum_sub_distrib]
 apply sum_congr rfl;intro i _;simp only[signed,sub_mul]
theorem mask_bound {B:ℕ}(bp:0<B)(even:B=2*(B/2))(P i:ℕ):
 |signed B P i|≤(B/2:ℕ):=by
 have h:unsigned B P i<B:=Nat.mod_lt _ bp
 unfold signed;rw[abs_le];omega
theorem product_coeff {n:ℕ}(x y:ℕ→ℤ)(k:ℕ):
 ((vec n x)*(vec n y)).coeff k=∑i∈range n,x i*(if i≤k ∧ k-i<n then y (k-i) else 0):=by
 rw[show vec n x=∑i∈range n,monomial i (x i) by rfl,sum_mul,finset_sum_coeff]
 apply sum_congr rfl;intro i hi
 rw[←C_mul_X_pow_eq_monomial,mul_assoc,coeff_C_mul,coeff_X_pow_mul',coeff_vec]
 split_ifs <;>simp_all
theorem convolution_bound {n:ℕ}{A D:ℤ}{x y:ℕ→ℤ}
 (px:∀i<n,|x i|≤A)(py:∀i<n,|y i|≤D)(dy:0≤D)(k:ℕ):
 |((vec n x)*(vec n y)).coeff k|≤ n*A*D:=by
 rw[product_coeff]
 calc
  _ ≤ ∑i∈range n,|x i*(if i≤k ∧ k-i<n then y (k-i) else 0)|:=abs_sum_le_sum_abs _ _
  _ ≤ ∑_i∈range n,A*D:=by
   apply sum_le_sum;intro i hi;rw[abs_mul];apply mul_le_mul (px _ (mem_range.mp hi)) _ (abs_nonneg _) ((abs_nonneg _).trans (px _ (mem_range.mp hi)))
   split_ifs with h;exact py _ h.2;simpa using dy
  _ = _:=by simp;ring
/-- One evaluation checks every row of a two-channel Hankel matrix-vector
product.  The margin tests still run afterwards on actual integer digits. -/
theorem verifyPair {n B:ℕ}{r s x y:ℕ→ℤ}{P:ℕ}{A D:ℤ}
 (bp:0<B)(even:B=2*(B/2))
 (rfit:∀i<n,|r i|≤A)(sfit:∀i<n,|s i|≤A)(xfit:∀i<n,|x i|≤D)(yfit:∀i<n,|y i|≤D)
 (dn:0≤D)(budget:2*(n:ℤ)*A*D<(B/2:ℕ))
 (value:((vec n r).eval (B:ℤ))*((vec n x).eval (B:ℤ))+((vec n s).eval (B:ℤ))*((vec n y).eval (B:ℤ))=
   (vec (2*n) (signed B P)).eval (B:ℤ)):
 vec n r*vec n x+vec n s*vec n y=vec (2*n) (signed B P):=by
 apply equal_by_radix (B:ℤ) (by exact_mod_cast bp)
 · simpa only[eval_add,eval_mul] using value
 · intro k
   have p:=convolution_bound rfit xfit dn k
   have q:=convolution_bound sfit yfit dn k
   have b:|(vec (2*n) (signed B P)).coeff k|≤(B/2:ℕ):=by
    rw[coeff_vec];split_ifs <;>first|exact mask_bound bp even P k|simp only[abs_zero];exact Int.natCast_nonneg _
   have := abs_sub ((vec n r*vec n x+vec n s*vec n y).coeff k) ((vec (2*n) (signed B P)).coeff k)
   rw[coeff_add] at this ⊢
   have m:=abs_add_le ((vec n r*vec n x).coeff k) ((vec n s*vec n y).coeff k)
   have ev:(B:ℤ)=2*(B/2:ℕ):=by exact_mod_cast even
   linarith
#print axioms verifyPair
end
end SphericalDesigns.Construction.ExactWordConvolution
