import SphericalDesigns.LegendreODE
import SphericalDesigns.WaveSeed
namespace SphericalDesigns.Polar.BinomialSeed
open Finset Polynomial
noncomputable section
set_option maxHeartbeats 700000

/-- Real endpoint jets with the manuscript's unphased Rodrigues convention. -/
def edge(n m:ℕ):ℝ:=rawWave m n 1
theorem edge_closed (b m:ℕ):
 edge (b+m) m=((b+m+m).factorial:ℝ)/(2^m*(m.factorial:ℝ)*(b.factorial:ℝ)):=by
 apply Complex.ofReal_injective
 unfold edge;rw[rawWave_complex];push_cast;exact jat_factor b m
lemma jet_step(n m:ℕ):2*((m:ℝ)+1)*edge n (m+1)=((n:ℝ)-m)*(n+m+1)*edge n m:=by
 apply Complex.ofReal_injective
 unfold edge;push_cast;rw[rawWave_complex,rawWave_complex];exact jet_same n m

/-- Unnormalized kth term of the finite polar Jacobi series in u=(1-z)/2. -/
def coeff(n m k:ℕ):ℝ:=2^k*edge n (m+k)/(k.factorial:ℝ)
theorem initial(n m:ℕ):coeff n m 0=edge n m:=by simp[coeff]
theorem recurrence(n m k:ℕ):
 ((k:ℝ)+1)*(m+k+1)*coeff n m (k+1)=
 ((n:ℝ)-(m+k))*(n+(m+k)+1)*coeff n m k:=by
 have h:=jet_step n (m+k)
 unfold coeff;rw[pow_succ,Nat.factorial_succ,show m+(k+1)=m+k+1 by omega]
 push_cast at h ⊢
 have non:(k.factorial:ℝ)≠0:=by positivity
 have nz:(k:ℝ)+1≠0:=by positivity
 field_simp[non,nz]

 linear_combination h
lemma positive (b m:ℕ):0<edge (b+m) m:=by rw[edge_closed];positivity
lemma coeff_nonnegative(n m k:ℕ):0≤coeff n m k:=by
 by_cases h:m+k≤n
 · obtain ⟨b,rfl⟩:=Nat.exists_eq_add_of_le' h
   exact div_nonneg (mul_nonneg (by positivity) (positive _ _).le) (by positivity)
 · have neg:n<m+k:=by omega
   have z:edge n (m+k)=0:=rawWave_past neg 1
   simp[coeff,z]
theorem true_series(n m:ℕ)(y:ℝ):
 rawWave m n (1-2*y)=∑k∈range (n+1),(-y)^k*coeff n m k:=by
 let p:=derivative^[m] (realLegendre n)
 have deg:(taylor (1:ℝ) p).natDegree<n+1:=by
  rw[natDegree_taylor]
  have t:=natDegree_iterate_derivative (realLegendre n) m
  have d:(realLegendre n).natDegree=n:=by
    calc _=((realLegendre n).map Complex.ofRealHom).natDegree:=(natDegree_map_eq_of_injective (f:=Complex.ofRealHom) Complex.ofReal_injective (realLegendre n)).symm
         _=n:=by rw[map_realLegendre,legendre_degree]
  dsimp[p];omega
 have E:=eval_eq_sum_range' deg (-2*y)
 rw[taylor_apply,eval_comp] at E
 simp only[eval_add,eval_X,eval_C] at E
 have cf(k:ℕ):(taylor (1:ℝ) p).coeff k=edge n (m+k)/(k.factorial:ℝ):=by
  rw[taylor_coeff];apply (eq_div_iff (by positivity)).mpr
  unfold edge rawWave
  rw[Nat.add_comm m k,Function.iterate_add_apply]
  change (hasseDeriv k p).eval 1*(k.factorial:ℝ)=((derivative^[k]) p).eval 1
  rw[←factorial_smul_hasseDeriv];simp [p,mul_comm]
 rw[show 1-2*y=(-2*y)+1 by ring,show rawWave m n (-2*y+1)=p.eval (-2*y+1) from rfl,E]
 apply sum_congr rfl;intro k _
 change (taylor 1 p).coeff k * _=_
 rw[cf];unfold coeff;rw[show -2*y=2*(-y) by ring,mul_pow];ring
#print axioms true_series
#print axioms recurrence
end
end SphericalDesigns.Polar.BinomialSeed
