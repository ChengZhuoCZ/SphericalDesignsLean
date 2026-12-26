import SphericalDesigns.Box954.FrequencyOnCloud
import SphericalDesigns.Box954.PeriodicWords
open scoped BigOperators
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Complex Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000
def physicalLinear{j:Fin 504}(P:AtSite j)(u:ℝ):ℂ:=
 (siteMass j:ℂ)*(Real.cos (hR*u):ℂ)+I*(u:ℂ)*
  linFrequency hR u ((chartSign j (siteMass j*siteZ j P.X):ℝ):ℂ)
    ((siteMass j*siteV j P.X P.Y:ℝ):ℂ)
theorem physical_origin{j:Fin 504}(P:AtSite j)(u:ℝ):
 (siteMass j:ℂ)*linOffset P (I*(u:ℂ)*(localSourceSign j:ℂ))=physicalLinear P u:=by
 rw[show I*(u:ℂ)*(localSourceSign j:ℂ)=I*((localSourceSign j*u:ℝ):ℂ) by push_cast;ring,origin_frequency]
 unfold physicalLinear chartSign localSourceSign
 split_ifs <;>simp only[one_mul,neg_one_mul,mul_neg,Real.sin_neg,Real.cos_neg,Complex.ofReal_neg,linFrequency] <;>ring
lemma degree_zero{j:Fin 504}(P:AtSite j):P.base 0+P.moved 0=0:=by
 have mass:(firstSize j:ℝ)+(secondSize j:ℝ)=siteMass j:=by
  simpa only[siteMass,Nat.cast_add] using congrArg (fun n:ℕ=>(n:ℝ)) (actual_split j).1
 rw[factor_is_true_moment]
 simp only[pow_zero,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one,
  Nat.factorial_zero,Nat.cast_one,div_one,mass]
 norm_num[originLinear]
theorem source_word(P:(j:Fin 504)→AtSite j)(j:Fin 504)(n:ℕ)(u:ℝ):
 (I*(u:ℂ)*(localSourceSign j:ℂ))^n*(((P j).base n+(P j).moved n:ℝ):ℂ)=
 (I*(u:ℂ))^n*AtSite.fullWord P n j:=by
 by_cases h:252≤j.val
 · simp only[localSourceSign,AtSite.fullWord,h,ite_true,Complex.ofReal_mul,Complex.ofReal_pow,Complex.ofReal_neg,Complex.ofReal_one,mul_pow];ring
 · simp only[localSourceSign,AtSite.fullWord,h,ite_false,Complex.ofReal_one,mul_one]
/-- Exact equality (1), including all motion-induced moments, the two actual
endpoint constraints, the northern and southern signs and the nonzero
frequency phase. Taking the real part gives the manuscript's cosine rows. -/
theorem moved_exponential_decomposition(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(u:ℝ):
 let P: (j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
 HasSum (fun n:ℕ=>∑j:Fin 504,exp (I*(u:ℂ)*(chartBase j:ℂ))*((I*(u:ℂ))^n*AtSite.fullWord P n j))
  ((∑i:CloudVertex,exp (I*(u:ℂ)*((954*Real.arccos ((actualPoint q V i).val 2):ℝ):ℂ)))-
   ∑j:Fin 504,exp (I*(u:ℂ)*(chartBase j:ℂ))*physicalLinear (P j) u):=by
 let P: (j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
 dsimp only
 let e(j:Fin 504):ℂ:=exp (I*(u:ℂ)*(chartBase j:ℂ))
 have h(j:Fin 504):HasSum (fun n:ℕ=>e j*((I*(u:ℂ))^n*AtSite.fullWord P n j))
   (e j*(expOffset (P j) (I*(u:ℂ)*(localSourceSign j:ℂ))-physicalLinear (P j) u)):=by
  have d:= (full_exp_moment (P j) (I*(u:ℂ)*(localSourceSign j:ℂ))).mul_left (e j)
  simp_rw[source_word P j,physical_origin] at d
  exact d
 have A:=hasSum_sum (s:=univ) (fun j _=>h j)
 simp only[mul_sub,Finset.sum_sub_distrib] at A
 rw[cloud_exp];exact A
#print axioms moved_exponential_decomposition
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
