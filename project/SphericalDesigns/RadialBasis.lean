import SphericalDesigns.GradientOrthonormality
import Mathlib.Algebra.Polynomial.Sequence
import Mathlib.RingTheory.Polynomial.DegreeLT
open Polynomial Module
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
noncomputable section
def rawPoly (m k:ℕ):ℝ[X]:=derivative^[m] (realLegendre (m+k))
lemma rawPoly_complex (m k:ℕ):(rawPoly m k).map Complex.ofRealHom=associated m k:=by
  rw[rawPoly,←iterate_derivative_map,map_realLegendre,associated,Nat.add_comm m k]
lemma rawPoly_degree (m k:ℕ):(rawPoly m k).degree=k:=by
  have e:=rawPoly_complex m k
  have d: (associated m k).degree=k:=by
    rw[degree_eq_natDegree]
    · rw[associated_degree]
    · intro h; have := associated_coeff_top m k; simp[h] at this
  rw[←e,Polynomial.degree_map_eq_of_injective Complex.ofReal_injective] at d
  exact d
def radialSeq (m:ℕ):Polynomial.Sequence ℝ:=⟨rawPoly m,rawPoly_degree m⟩
def member (m k:ℕ)(i:Fin (k+1)):degreeLT ℝ (k+1):=
  ⟨rawPoly m i,mem_degreeLT.mpr (by rw[rawPoly_degree];exact_mod_cast i.isLt)⟩
lemma member_li (m k:ℕ):LinearIndependent ℝ (member m k):=by
  apply LinearIndependent.of_comp (degreeLT ℝ (k+1)).subtype
  exact (radialSeq m).linearIndependent.comp (fun i:Fin (k+1)=>i.val) Fin.val_injective
def finiteBasis (m k:ℕ):Basis (Fin (k+1)) ℝ (degreeLT ℝ (k+1)):=
  basisOfLinearIndependentOfCardEqFinrank (member_li m k)
    (finrank_eq_card_basis (degreeLT.basis ℝ (k+1))).symm
lemma finiteBasis_val (m k:ℕ)(i:Fin (k+1)):(finiteBasis m k i : ℝ[X])=rawPoly m i:=by
  have h:=coe_basisOfLinearIndependentOfCardEqFinrank (member_li m k)
    (finrank_eq_card_basis (degreeLT.basis ℝ (k+1))).symm
  exact congrArg Subtype.val (congrFun h i)

theorem radial_basis_expansion (m k:ℕ)(q:ℝ[X])(hq:q.natDegree≤k):
   ∃ c:Fin (k+1)→ℝ,q=∑i,c i • rawPoly m i:=by
  have qlt:q∈degreeLT ℝ (k+1):=mem_degreeLT.mpr (lt_of_le_of_lt degree_le_natDegree (by exact_mod_cast Nat.lt_succ_of_le hq))
  let v:degreeLT ℝ (k+1):=⟨q,qlt⟩
  let b:=finiteBasis m k
  use fun i=>b.repr v i
  have e:=congrArg (degreeLT ℝ (k+1)).subtype (b.sum_repr v)
  simp only [map_sum,map_smul] at e
  change (∑i,b.repr v i • ((finiteBasis m k i):ℝ[X]))=q at e
  simpa only [finiteBasis_val] using e.symm
end
end SphericalDesigns.Polar
