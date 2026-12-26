import SphericalDesigns.Box954.RawRingFourier
import SphericalDesigns.Box954.FrameCriterion
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
def ringMass (N:ℕ)(A B:OrderSlot→ℂ)(s:ℝ):ℝ:=
 if h:N=0 then 0 else
  haveI:NeZero N:=⟨h⟩
  (N:ℝ)*∑r:ZMod N,(‖nonconstant (foldedAmplitudes ord A s) r‖^2+‖foldedAmplitudes ord B s r‖^2)
lemma mass_formula (N:ℕ)(A B:OrderSlot→ℂ)(s:ℝ):
 (∑i:Fin N,((ringEval ord A s i - northAverage (N:=N) (ringEval ord A s))^2+(ringEval ord B s i)^2))=ringMass N A B s:=by
 by_cases h:N=0
 · subst N;simp[ringMass]
 · letI:NeZero N:=⟨h⟩
   rw[ringMass,dif_neg h,sum_add_distrib,sum_add_distrib,mul_add]
   congr 1
   · exact polygon_centered _ _ _
   · exact polygon_energy _ _ _
/-- Complete original two-component form, including residue zero for the
east term and its removal for the centered meridian term. No positivity of
a signed alias estimate is an input. -/
theorem physical_residue_exact (q:chartCell)(y:OscRows 953):
 actualFrame q y=∑j:Fin 504,
   (ringMass (firstSize j) (fullCoeff q y j true true) (fullCoeff q y j true false) (phaseA j)+
    ringMass (secondSize j) (fullCoeff q y j false true) (fullCoeff q y j false false) (phaseB j)):=by
 unfold actualFrame;rw[Fintype.sum_sigma]
 apply sum_congr rfl;intro j _
 rw[Fintype.sum_sum_type]
 simp only [fieldMean,analytic_ring_A,analytic_ring_B]
 exact congrArg₂ (·+·) (mass_formula ..) (mass_formula ..)
#print axioms physical_residue_exact
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
