import SphericalDesigns.MeridionalParseval
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Algebra.Polynomial.Eval.Degree
namespace SphericalDesigns.Construction.MeridianFourier
open Finset Set Real MeasureTheory
open scoped Polynomial
noncomputable section
set_option maxHeartbeats 600000
def phi (b:Bool)(j:ℤ)(x:ℝ):ℝ:=wave b ((j:ℝ)*x)
def trigSpan (b:Bool)(n:ℕ):Submodule ℝ (ℝ→ℝ):=Submodule.span ℝ (Set.range (fun j:Fin (n+1)=>phi b j.val))
lemma phi_mem (b:Bool){n:ℕ}(j:ℤ)(h:j.natAbs≤n):phi b j∈trigSpan b n:=by
  cases j with
  | ofNat j => exact Submodule.subset_span ⟨⟨j,Nat.lt_succ_of_le (by simpa using h)⟩,rfl⟩
  | negSucc j =>
    have g:phi b (j+1:ℕ)∈trigSpan b n:=Submodule.subset_span ⟨⟨j+1,by simpa using h⟩,rfl⟩
    cases b
    · convert g using 1;ext x;simp[phi,wave,Int.cast_negSucc];rw[show (-1+-(j:ℝ))*x=-(((j:ℝ)+1)*x) by ring];simp
    · convert (trigSpan true n).neg_mem g using 1;ext x;simp[phi,wave,Int.cast_negSucc];rw[show (-1+-(j:ℝ))*x=-(((j:ℝ)+1)*x) by ring];simp
lemma span_mono (b:Bool){n m:ℕ}(le:n≤m):trigSpan b n≤trigSpan b m:=by
  rw[trigSpan,Submodule.span_le];rintro _ ⟨i,rfl⟩
  exact phi_mem b _ (by simpa using (Nat.le_of_lt_succ i.isLt).trans le)

private lemma split_cos (b:Bool)(j:ℤ): (fun x=>phi b j x * cos x)=
    (1/2:ℝ) • (phi b (j+1)+phi b (j-1)):=by
  ext x;cases b <;> dsimp[phi,wave] <;> push_cast <;> simp only[add_mul,sub_mul,one_mul,cos_add,cos_sub,sin_add,sin_sub] <;> ring
private lemma split_sin (b:Bool)(j:ℤ): (fun x=>phi b j x * sin x)=
    (if b then -(1/2:ℝ) else 1/2) • (phi (!b) (j+1)-phi (!b) (j-1)):=by
  ext x;cases b <;> dsimp[phi,wave] <;> push_cast <;> simp only[add_mul,sub_mul,one_mul,cos_add,cos_sub,sin_add,sin_sub] <;> ring

lemma multiply_wave (even:Bool){b:Bool}{n:ℕ}{f:ℝ→ℝ}(h:f∈trigSpan b n):
    (fun x=>f x*(if even then cos x else sin x))∈trigSpan (if even then b else !b) (n+1):=by
  let Q:=trigSpan (if even then b else !b) (n+1)
  change f∈Submodule.span ℝ _ at h
  induction h using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨j,rfl⟩:=hx
    have hi:( ((j.val:ℤ)+1)).natAbs≤n+1:=by omega
    have lo:( ((j.val:ℤ)-1)).natAbs≤n+1:=by omega
    cases even
    · simp only[Bool.false_eq_true,ite_false];rw[split_sin]
      exact (trigSpan (!b) (n+1)).smul_mem _ ((trigSpan (!b) (n+1)).sub_mem (phi_mem _ _ hi) (phi_mem _ _ lo))
    · simp only[ite_true];rw[split_cos]
      exact (trigSpan b (n+1)).smul_mem _ ((trigSpan b (n+1)).add_mem (phi_mem _ _ hi) (phi_mem _ _ lo))
  | zero => simpa only[Pi.zero_apply,zero_mul] using (show (0:ℝ→ℝ)∈Q from Q.zero_mem)
  | add f g hf hg pf pg =>
    convert Q.add_mem pf pg using 1;ext x;dsimp;ring
  | smul a f hf pf =>
    convert Q.smul_mem a pf using 1;ext x;dsimp;ring

lemma const_one_mem : (fun _:ℝ=>(1:ℝ))∈trigSpan false 0:=by
  convert (phi_mem false 0 (n:=0) (by decide)) using 1;ext x;simp[phi,wave]
theorem cos_power (r:ℕ): (fun x=>cos x^r)∈trigSpan false r:=by
  induction r with
  | zero=>simpa using const_one_mem
  | succ n ih=>simpa only[pow_succ,ite_true] using multiply_wave true ih
def sineParity : ℕ→Bool | 0=>false | n+1=> !(sineParity n)
theorem trigonometric_monomial (q r:ℕ):
    (fun x=>sin x^q*cos x^r)∈trigSpan (sineParity q) (q+r):=by
  induction q with
  | zero=>simpa[sineParity] using cos_power r
  | succ q ih=>
    have h:=multiply_wave false ih
    rw[show q+1+r=q+r+1 by omega];simp only[sineParity,Bool.false_eq_true,ite_false] at h ⊢
    convert h using 1;ext x;dsimp;rw[pow_succ];ring

/-- Sharp bandwidth and exact parity of sin^m times a degree-k polynomial
in the cosine. The assertion is about ordinary finite function-space span. -/
theorem polynomial_profile (m k:ℕ)(p:ℝ[X])(hp:p.natDegree≤k):
    (fun x=>sin x^m*p.eval (cos x))∈trigSpan (sineParity m) (m+k):=by
  let V:=trigSpan (sineParity m) (m+k)
  let G:=fun j:ℕ=>fun x:ℝ=>sin x^m*cos x^j
  have e:(fun x=>sin x^m*p.eval (cos x))=∑j∈Finset.range (k+1),p.coeff j • (G j):=by
    ext x;simp only[Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hp),Finset.mul_sum,Finset.sum_apply,Pi.smul_apply,smul_eq_mul];apply Finset.sum_congr rfl;intro j _;dsimp[G];ring
  rw[e];apply V.sum_mem;intro j hj
  exact V.smul_mem _ (span_mono _ (by have :=Finset.mem_range.mp hj;omega : m+j≤m+k) (trigonometric_monomial m j))
end
end SphericalDesigns.Construction.MeridianFourier
