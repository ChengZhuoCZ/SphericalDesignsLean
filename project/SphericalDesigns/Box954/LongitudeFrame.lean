import SphericalDesigns.Box954.ActualYoungRule
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset FiniteBand Staggered SphericalDesigns.Polar
noncomputable section
lemma single_center_raw {N:ℕ}[NeZero N](f:ZMod N→ℂ)(r:ZMod N):
 ‖nonconstant f r‖^2≤‖f r‖^2:=by
 by_cases h:r=0 <;>simp[h,nonconstant]
def pairBudget(N d:ℕ)(A B C D:OrderSlot→ℂ):ℝ:=
 if e:N=0 then 0 else
  haveI:NeZero N:=⟨e⟩
  (N:ℝ)*∑r:ZMod N,(price N d r A C true+price N d r B D false)
lemma budget_real_pair(N d:ℕ)(A B C D:OrderSlot→ℂ)(s:ℝ):
 pairBudget N d A B C D≤ringMass N A B s+ringMass N C D (s+1/2):=by
 by_cases e:N=0
 · simp[e,pairBudget,ringMass]
 · letI:NeZero N:=⟨e⟩
   simp only[pairBudget,ringMass,dif_neg e,←mul_add,←sum_add_distrib]
   apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg N)
   apply sum_le_sum;intro r _
   have n:=price_valid N d r A C s true
   have z:=price_valid N d r B D s false
   have b:=single_center_raw (foldedAmplitudes ord B s) r
   have w:=single_center_raw (foldedAmplitudes ord D (s+1/2)) r
   linarith only[n,z,b,w]
lemma ringMass_zero_coeff (N:ℕ)(s:ℝ):ringMass N (fun _=>0) (fun _=>0) s=0:=by
 rw[←mass_formula];simp[ringEval,northAverage]
def tailCoeff(q:chartCell)(y:OscRows 953)(j:Fin 504)(dir:Bool):OrderSlot→ℂ:=
 if secondSize j=0 then fun _=>0 else fullCoeff q y j false dir
def groupFrame(q:chartCell)(y:OscRows 953)(j:Fin 504):ℝ:=
 pairBudget (firstSize j) (distIx j).val (fullCoeff q y j true true) (fullCoeff q y j true false) (tailCoeff q y j true) (tailCoeff q y j false)
theorem groupFrame_valid(q:chartCell)(y:OscRows 953)(j:Fin 504):
 groupFrame q y j ≤ringMass (firstSize j) (fullCoeff q y j true true) (fullCoeff q y j true false) (phaseA j)+
  ringMass (secondSize j) (fullCoeff q y j false true) (fullCoeff q y j false false) (phaseB j):=by
 have g:=budget_real_pair (firstSize j) (distIx j).val (fullCoeff q y j true true) (fullCoeff q y j true false) (tailCoeff q y j true) (tailCoeff q y j false) (phaseA j)
 change groupFrame q y j≤_ at g
 by_cases h:secondSize j=0
 · simp only[tailCoeff,if_pos h,ringMass_zero_coeff,add_zero] at g
   have z:ringMass (secondSize j) (fullCoeff q y j false true) (fullCoeff q y j false false) (phaseB j)=0:=by rw[h];rfl
   rw[z,add_zero];exact g
 · have eq:firstSize j=secondSize j:=by
     have e:=(actual_split j).2
     split_ifs at e with z
     · exact False.elim (h e.2)
     · exact e
   simp only[tailCoeff,if_neg h] at g
   conv_rhs=>rhs;rw[←eq]
   exact g
/-- Finite-band version of the manuscript p.16–17 diagonal lower form, valid for the genuine
sampled gradients on all 910116 points and every latitude in the chart.
It is not yet an assertion that this signed form is coercive. -/
theorem physical_longitude_lower(q:chartCell)(y:OscRows 953):
 (∑j,groupFrame q y j)≤actualFrame q y:=by
 rw[physical_residue_exact]
 exact sum_le_sum (fun j _=>groupFrame_valid q y j)
#print axioms physical_longitude_lower
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
