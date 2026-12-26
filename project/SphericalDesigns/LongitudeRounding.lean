import SphericalDesigns.LongitudePolicy
namespace SphericalDesigns.Construction.Staggered
open Finset
def rounded (m N:ℕ):ℕ:=(2*m+N)/(2*N)
def paperPenalty(m N:ℕ):ℕ:=(max 1 (rounded m N-1))^2
/-- Sharp inequality even when r=N/2 and k is negative: rounding is
nearest-integer, with positive half-ties rounded upward. -/
lemma rounded_controls {N r:ℕ}(n:0<N)(half:2*r≤N)(k:ℤ):
 k.natAbs≤rounded ((r:ℤ)+k*N).natAbs N:=by
 unfold rounded;apply (Nat.le_div_iff_mul_le (by omega)).2
 have tr:=abs_sub ((r:ℤ)+k*N) (r:ℤ)
 rw[add_sub_cancel_left,abs_mul,abs_of_nonneg (Int.natCast_nonneg N),
  abs_of_nonneg (Int.natCast_nonneg r)] at tr
 rw[Int.abs_eq_natAbs (k:ℤ),Int.abs_eq_natAbs ((r:ℤ)+k*N)] at tr
 have h:k.natAbs*N≤((r:ℤ)+k*N).natAbs+r:=by exact_mod_cast tr
 calc
  k.natAbs * (2*N)=2*(k.natAbs*N):=by ring
  _≤2*((r:ℤ)+k*N).natAbs+N:=by omega
lemma paper_dominates {N r:ℕ}(n:0<N)(half:2*r≤N)(k:ℤ)(h:2≤|k|):
 (|(k:ℝ)|-1)^2 ≤ (paperPenalty ((r:ℤ)+k*N).natAbs N:ℝ):=by
 have kb:=rounded_controls n half k
 have l:2≤k.natAbs:=by rw[Int.abs_eq_natAbs] at h;exact_mod_cast h
 have lower:k.natAbs-1≤max 1 (rounded ((r:ℤ)+k*N).natAbs N-1):=by omega
 rw[←Int.cast_abs,Int.abs_eq_natAbs,Int.cast_natCast,paperPenalty,Nat.cast_pow]
 have eq:((k.natAbs-1:ℕ):ℝ)=(k.natAbs:ℝ)-1:=by rw[Nat.cast_sub (by omega)];norm_num
 rw[←eq];exact pow_le_pow_left₀ (by positivity) (by exact_mod_cast lower) 2
lemma nearest_two {q r:ℤ}(hr:0<r)(hq:2*r≤q)(k:ℤ):
 (|r+k*q|=r ∨ |r+k*q|=q-r) ↔ k=0 ∨ k= -1:=by
 have qp:0<q:=by omega
 constructor
 · intro eq
   by_contra hp;push_neg at hp
   rcases (show k≤ -2 ∨ 1≤k by omega) with hn|hn
   · have b:=mul_le_mul_of_nonneg_right hn qp.le
     rw[abs_of_neg (by nlinarith:r+k*q<0)] at eq;rcases eq with e|e <;>nlinarith
   · have b:=mul_le_mul_of_nonneg_right hn qp.le
     rw[abs_of_nonneg (by nlinarith:0≤r+k*q)] at eq;rcases eq with e|e <;>nlinarith
 · rintro (e|e) <;>subst k
   · simp [abs_of_pos hr]
   · right;rw[abs_of_nonpos (by nlinarith:r+ -1*q≤0)];ring
lemma outer_neighbors {q r:ℤ}(hr:0<r)(hq:2*r<q)(k:ℤ):
 (|r+k*q|=q-r ∨ |r+k*q|=q+r) ↔ k=1 ∨ k= -1:=by
 have qp:0<q:=by omega
 constructor
 · intro eq;by_contra hp;push_neg at hp
   rcases (show k≤ -2 ∨ k=0 ∨ 2≤k by omega) with hn|hn|hn
   · have b:=mul_le_mul_of_nonneg_right hn qp.le
     rw[abs_of_neg (by nlinarith:r+k*q<0)] at eq;rcases eq with e|e <;>nlinarith
   · subst k;simp [abs_of_pos hr] at eq;omega
   · have b:=mul_le_mul_of_nonneg_right hn qp.le
     rw[abs_of_nonneg (by nlinarith:0≤r+k*q)] at eq;rcases eq with e|e <;>nlinarith
 · rintro (e|e) <;>subst k
   · right;rw[abs_of_nonneg (by nlinarith:0≤r+1*q)];ring
   · left;rw[abs_of_nonpos (by nlinarith:r+ -1*q≤0)];ring
#print axioms paper_dominates
#print axioms nearest_two
#print axioms outer_neighbors
end SphericalDesigns.Construction.Staggered
