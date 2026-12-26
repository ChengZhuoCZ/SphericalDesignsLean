import SphericalDesigns.NonlinearMajorant
import Mathlib.Data.Nat.Choose.Sum
namespace SphericalDesigns.Construction.Latitude
open Real Finset
noncomputable section
set_option maxHeartbeats 1000000
lemma trinomial (n:ℕ)(a b c:ℝ):
  (∑i∈range (n+1),∑j∈range (n-i+1), ((n.choose i:ℕ):ℝ)*((n-i).choose j:ℝ)*a^i*b^j*c^(n-i-j))=
   (a+(b+c))^n:=by
  rw[add_pow]
  apply sum_congr rfl;intro i _
  rw[add_pow b c,Finset.mul_sum,Finset.sum_mul];apply sum_congr rfl;intro j _;ring

lemma even_pair_sum (n:ℕ)(z s:ℝ):
  (∑i∈range (n+1), if Even i then ((n.choose i:ℕ):ℝ)*z^(n-i)*(s^2)^(i/2) else 0)
     =((z+s)^n+(z-s)^n)/2:=by
  rw[add_comm z s,sub_eq_add_neg,add_comm z (-s),add_pow,add_pow,←sum_add_distrib,Finset.sum_div]
  apply sum_congr rfl;intro i _
  by_cases ep:Even i
  · obtain ⟨j,hj⟩:=ep;have hh:i=2*j:=by omega
    rw[if_pos (show Even i by exact ⟨j,hj⟩),hh,Nat.mul_div_cancel_left _ (by decide:0<2),pow_mul,pow_mul]
    simp only[even_two.neg_pow];ring
  · have o:=Nat.not_even_iff_odd.mp ep
    rw[if_neg ep,o.neg_pow];ring

def summand (n i j k:ℕ)(z v q:ℝ):ℝ:=
  (n.choose i:ℝ)*z^(n-i)*((i/2).choose j:ℝ)*((i/2-j).choose k:ℝ)*
      (2*v)^j*q^k*(1/4:ℝ)^(i/2-j-k)
def expanded (n:ℕ)(p:ℕ→ℕ→ℕ→Bool)(z v q:ℝ):ℝ:=
 ∑i∈range (n+1),if Even i then
   ∑j∈range (i/2+1),∑k∈range (i/2-j+1),if p i j k then summand n i j k z v q else 0 else 0

lemma expand_all (n:ℕ)(z v q s:ℝ)(hs:s^2=1/4+2*v+q):
  expanded n (fun _ _ _=>true) z v q = ((z+s)^n+(z-s)^n)/2:=by
  rw[←even_pair_sum];unfold expanded;apply sum_congr rfl;intro i _
  split
  · simp only[ite_true]
    rw[hs,show 1/4+2*v+q=2*v+(q+1/4) by ring,←trinomial,Finset.mul_sum]
    apply sum_congr rfl;intro j _;rw[Finset.mul_sum];apply sum_congr rfl;intro k _;unfold summand;ring
  · rfl

/-- The total ordinary degree of each term in z,v at the manuscript's
substitution q=−z². -/
def termDegree (n i j k:ℕ):ℕ:=n-i+j+2*k
def nonlinear (n:ℕ)(z v:ℝ):ℝ:=expanded n (fun i j k=>decide (2≤termDegree n i j k)) z v (-z^2)/(n.factorial:ℝ)

lemma abs_term (n i j k:ℕ)(z v:ℝ):
    |summand n i j k z v (-z^2)|=summand n i j k |z| |v| (|z|^2):=by
  unfold summand
  simp only[abs_mul,abs_pow,abs_neg,abs_div,abs_one,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _),abs_of_nonneg (by norm_num : (0:ℝ)≤2),abs_of_nonneg (by norm_num : (0:ℝ)≤4)]
lemma positive_term (n i j k:ℕ){z v q:ℝ}(a:0≤z)(b:0≤v)(c:0≤q):0≤summand n i j k z v q:=by
  unfold summand;positivity

/-- Discarding the constant and linear monomials can only decrease the
absolute-coefficient majorant, regardless of input signs. -/
lemma expanded_abs_le (n:ℕ)(p:ℕ→ℕ→ℕ→Bool)(z v:ℝ):
    |expanded n p z v (-z^2)|≤expanded n (fun _ _ _=>true) |z| |v| (|z|^2):=by
  unfold expanded
  apply (Finset.abs_sum_le_sum_abs ..).trans
  apply sum_le_sum;intro i _;split
  · apply (Finset.abs_sum_le_sum_abs ..).trans;apply sum_le_sum;intro j _
    apply (Finset.abs_sum_le_sum_abs ..).trans;apply sum_le_sum;intro k _
    simp only[ite_true];split
    · rw[abs_term]
    · simpa using positive_term n i j k (abs_nonneg z) (abs_nonneg v) (sq_nonneg |z|)
  · simp

theorem absolute_envelope (n:ℕ)(p:ℕ→ℕ→ℕ→Bool)(z v:ℝ):
    |expanded n p z v (-z^2)|≤(|z|+sqrt (1/4+2*|v|+z^2))^n:=by
  let s:=sqrt (1/4+2*|v|+z^2)
  have h:s^2=1/4+2*|v|+|z|^2:=by dsimp[s];rw[sq_sqrt (by positivity),sq_abs]
  have b:=expanded_abs_le n p z v;rw[expand_all n |z| |v| (|z|^2) s h] at b
  have hs:0≤s:=sqrt_nonneg _
  have c:|(|z|-s)^n|≤(|z|+s)^n:=by
    rw[abs_pow];apply pow_le_pow_left₀ (abs_nonneg _)
    rw[abs_le];constructor <;> linarith[abs_nonneg z]
  change _≤(|z|+s)^n;linarith only[b,c,le_abs_self ((|z|-s)^n)]
end
end SphericalDesigns.Construction.Latitude
