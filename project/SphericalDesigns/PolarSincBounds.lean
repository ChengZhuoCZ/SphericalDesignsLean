import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Tactic
namespace SphericalDesigns.Construction.PolarSinc
open Finset PowerSeries
set_option maxHeartbeats 1500000
set_option maxRecDepth 32768
def a(n:ℕ):ℚ:=(-9:ℚ)^n/(Nat.factorial (2*n+1):ℚ)
def C : Array ℚ := #[1/1,3/2,63/40,837/560,30861/22400,17739/14080,1031153733/896896000,53741151/51251200,333256356891/348508160000,113171178916431/129784438784000,16217148394960479/20394697523200000,1766910971557197/2436769054720000,3161168589734376307551/4780843414598451200000,316773650296571258727/525367408197632000000,311146646030927468340723/565895751115735040000000,13274445217536496675688434677/26475545895099886993408000000,2137998159938390328883284839037/4676200313939720300134400000000]
def c(i:ℕ):ℚ:=C[i]?.getD 0
def correction(n:ℕ):ℚ:=(if n=0 then 1 else 0) - ∑ i∈range (n+1),c i*a (n-i)
theorem c_tail {i : ℕ} (hi : 16 < i):c i=0:=by
 have sz : C.size ≤ i := by
  show 17 ≤ i
  exact hi
 unfold c;rw[Array.getElem?_eq_none sz];rfl
theorem c_small:∀i:Fin 17,|c i|≤2:=by decide +kernel
lemma c_bound(i:ℕ):|c i|≤2:=by
 by_cases h:i<17
 · exact c_small ⟨i,h⟩
 · rw[c_tail (by omega)];norm_num
theorem finite_error:(∑i∈range 33,|correction i|)<73/100:=by decide +kernel
lemma geom_a{n:ℕ}(hn:16≤n):|a n|≤(1/2:ℚ)^n:=by
 induction n,hn using Nat.le_induction with
 |base=>decide +kernel
 |succ k hk ih=>
  have e:a (k+1)=a k*((-9:ℚ)/((2*k+2:ℕ)*(2*k+3:ℕ):ℕ)):=by
   unfold a;rw[show 2*(k+1)+1=(2*k+1+1)+1 by omega,Nat.factorial_succ,Nat.factorial_succ,pow_succ]
   push_cast;field_simp <;> ring
  rw[e,abs_mul,pow_succ]
  apply mul_le_mul ih _ (abs_nonneg _) (by positivity)
  rw[abs_div,abs_of_nonneg (by positivity:0≤(((2*k+2:ℕ)*(2*k+3:ℕ):ℕ):ℚ))]
  have gg:(18:ℚ)≤(((2*k+2:ℕ)*(2*k+3:ℕ):ℕ):ℚ):=by exact_mod_cast (show 18≤(2*k+2)*(2*k+3) by nlinarith)
  rw[div_le_iff₀ (by positivity)];norm_num;push_cast at gg;nlinarith only[gg]
lemma correction_far{n:ℕ}(hn:33≤n):|correction n|≤34*(1/2:ℚ)^(n-16):=by
 have sh:∑i∈range (n+1), c i*a (n-i)=∑i∈range 17,c i*a (n-i):=by
  apply (sum_subset (range_mono (by omega)) ?_).symm
  intro i _ hi;rw[c_tail (by simpa only[mem_range,not_lt] using hi),zero_mul]
 rw[correction,if_neg (by omega),zero_sub,abs_neg,sh]
 calc
  _ ≤ ∑i∈range 17,|c i*a (n-i)|:=Finset.abs_sum_le_sum_abs ..
  _ ≤ ∑_i∈range 17,2*((1/2:ℚ)^(n-16)):=by
    apply sum_le_sum;intro i hi;have il:=mem_range.mp hi
    rw[abs_mul];apply mul_le_mul (c_bound i) _ (abs_nonneg _) (by norm_num)
    exact (geom_a (by omega)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega))
  _ = _:=by simp;ring
lemma total_far(k:ℕ):∑i∈range k,|correction (33+i)|≤1/1000*(1-(1/2:ℚ)^k):=by
 induction k with
 |zero=>simp
 |succ k ih=>
  rw[sum_range_succ,pow_succ]
  have h:=correction_far (n:=33+k) (by omega)
  rw[show 33+k-16=17+k by omega,pow_add] at h
  have p:0≤(1/2:ℚ)^k:=by positivity
  norm_num at h;linarith
theorem total_error(n:ℕ):∑i∈range n,|correction i|≤74/100:=by
 by_cases h:n≤33
 · have z:=sum_le_sum_of_subset_of_nonneg (range_mono h) (fun i _ _ =>abs_nonneg (correction i))
   linarith only[z,finite_error]
 · have z:=total_far (n-33)
   rw[show n=33+(n-33) by omega,Finset.sum_range_add]
   have p:0≤(1/2:ℚ)^(n-33):=by positivity
   linarith only[z,finite_error,p]
#print axioms total_error
end SphericalDesigns.Construction.PolarSinc
