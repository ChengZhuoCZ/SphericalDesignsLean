import SphericalDesigns.EndpointInverse
import Mathlib.Algebra.GeomSum
namespace SphericalDesigns.Construction.EndpointSeries
open Finset
noncomputable section
variable {E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
abbrev A(E:Type*) [NormedAddCommGroup E][NormedSpace ℝ E]:=E→L[ℝ]E
def P(T₀ Q:A E):ℕ→A E
 | 0 => 0
 | n+1 => Q+(1-Q*T₀)*P T₀ Q n
theorem residual (T₀ Q:A E)(n:ℕ):1-P T₀ Q n*T₀=(1-Q*T₀)^n:=by
 induction n with
 |zero=>simp[P]
 |succ n ih=>rw[P,pow_succ',←ih];noncomm_ring
theorem geoms (T₀ Q:A E)(n:ℕ):
 P T₀ Q n=∑j∈range n, (1-Q*T₀)^j*Q:=by
 induction n with
 |zero=>simp[P]
 |succ n ih=>rw[P,ih,Finset.sum_range_succ',Finset.mul_sum];simp only[pow_zero,one_mul,pow_succ',mul_assoc];abel
lemma pow_bound (X Y:A E){r b:ℝ}(rx:‖X‖≤r)(byy:‖Y‖≤b)(n:ℕ):‖X^n*Y‖≤r^n*b:=by
 induction n with
 |zero=>simpa using byy
 |succ n ih=>
   rw[pow_succ',mul_assoc,pow_succ',mul_assoc]
   exact (norm_mul_le _ _).trans (mul_le_mul rx ih (norm_nonneg _) ((norm_nonneg _).trans rx))
theorem doubleP (T₀ Q:A E)(n:ℕ):
 P T₀ Q (n+n)=P T₀ Q n+(1-Q*T₀)^n*P T₀ Q n:=by
 simp only[geoms,Finset.sum_range_add,Finset.mul_sum,pow_add,mul_assoc]
/-- Finite polynomial inverse of arbitrary order for the true operator T.
The only numerical premises are finite residual, preconditioner bound, and
tail T₀−T, not an assumed inverse of the finite truncation. -/
theorem estimate (T T₀ Q R:A E){r b U η:ℝ}(inv:T*R=1)(hq:‖Q‖≤b)(hr:‖R‖≤U)
 (h0:‖1-Q*T₀‖≤r)(tail:‖T₀-T‖≤η)(n:ℕ):
 ‖R-P T₀ Q n‖≤(r^n+b*(∑j∈range n,r^j)*η)*U:=by
 let G:=P T₀ Q n
 have gb:‖G‖≤b*∑j∈range n,r^j:=by
  dsimp[G];rw[geoms]
  calc
   _ ≤ ∑j∈range n,‖(1-Q*T₀)^j*Q‖:=norm_sum_le ..
   _ ≤ ∑j∈range n,r^j*b:=sum_le_sum fun j _=>pow_bound _ _ h0 hq j
   _ = _:=by rw[←sum_mul,mul_comm]
 have rd:R-G=(1-G*T₀)*R+G*((T₀-T)*R):=by
  have h:(1-G*T)*R=R-G:=by rw[sub_mul,one_mul,mul_assoc,inv,mul_one]
  rw[←h];noncomm_ring
 have a:‖(1-G*T₀)*R‖≤r^n*U:=by rw[show 1-G*T₀=(1-Q*T₀)^n from residual T₀ Q n];exact pow_bound _ _ h0 hr n
 have d:‖(T₀-T)*R‖≤η*U:=(norm_mul_le _ _).trans (mul_le_mul tail hr (norm_nonneg _) ((norm_nonneg _).trans tail))
 have y:= (norm_mul_le G ((T₀-T)*R)).trans (mul_le_mul gb d (norm_nonneg _) ((norm_nonneg _).trans gb))
 rw[rd];exact (norm_add_le _ _).trans (by linarith only[a,y])
/-- A verified power of the finite residual suffices. In particular no
smallness of the initial first power or invertibility of T₀ is required. -/
theorem powered_inverse [FiniteDimensional ℝ E] (T T₀ Q:A E)(n:ℕ){ρ b η:ℝ}
  (br:‖(1-Q*T₀)^n‖≤ρ)(bG:‖P T₀ Q n‖≤b)(dt:‖T₀-T‖≤η)(small:ρ+b*η<1):
 ∃R:A E,T*R=1 ∧ R*T=1 ∧ ‖R‖≤b/(1-(ρ+b*η)) ∧ ‖R-P T₀ Q n‖≤(ρ+b*η)*(b/(1-(ρ+b*η))):=by
  apply exterior_inverse T _ bG _ small
  have eq:1-P T₀ Q n*T=(1-P T₀ Q n*T₀)+P T₀ Q n*(T₀-T):=by noncomm_ring
  rw[eq];apply (norm_add_le _ _).trans;apply add_le_add
  · rwa[residual]
  · exact (norm_mul_le _ _).trans (mul_le_mul bG dt (norm_nonneg _) ((norm_nonneg _).trans bG))
end
end SphericalDesigns.Construction.EndpointSeries
