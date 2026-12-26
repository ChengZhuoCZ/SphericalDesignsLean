import SphericalDesigns.RealFiniteRing
import SphericalDesigns.Box954.PhysicalFourier
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real SphericalDesigns.Polar
open scoped ComplexConjugate
noncomputable section
abbrev OrderSlot:=Σd:Fin 953,Fin (d.val+1)
def ord(s:OrderSlot):ℕ:=s.2.val+1
def fullCoeff (q:chartCell)(y:OscRows 953)(j:Fin 504)(branch dir:Bool)(s:OrderSlot):ℂ:=
 let m:=ord s;let k:=s.1.val+1-m;let θ:=siteAngle q j branch
 conj (complexTest y s.1 s.2)*
 (if dir then ((localSourceSign j/954*realModeNorm m*northCol m k θ:ℝ):ℂ)
 else ((1/954*realModeNorm m*eastCol m k θ:ℝ):ℂ)*Complex.I)
lemma analytic_ring_A(q:chartCell)(y:OscRows 953)(j:Fin 504)(dir:Bool)(i:Fin (firstSize j)):
 rawProbe q y (⟨j,.inl i⟩,dir)=ringEval ord (fullCoeff q y j true dir) (phaseA j) i:=by
 rw[actual_lane_expansion];unfold ringEval
 rw[Fintype.sum_sigma];simp only [Complex.re_sum]
 apply sum_congr rfl;intro d _
 apply sum_congr rfl;intro m _
 apply congrArg Complex.re
 have ha:vertexAz ⟨j,.inl i⟩=polygonAngle _ (phaseA j) i:=actual_phase_A j i
 have ht:vertexTheta q ⟨j,.inl i⟩=siteAngle q j true:=by simp[vertexTheta,siteAngle,globalOffset]
 unfold laneCoeff;dsimp only;rw[ha,ht]
 cases dir <;>simp only[fullCoeff,ord,Bool.false_eq_true,if_false,if_true,Complex.real_smul,Complex.ofReal_mul] <;>ring
lemma analytic_ring_B(q:chartCell)(y:OscRows 953)(j:Fin 504)(dir:Bool)(i:Fin (secondSize j)):
 rawProbe q y (⟨j,.inr i⟩,dir)=ringEval ord (fullCoeff q y j false dir) (phaseB j) i:=by
 rw[actual_lane_expansion];unfold ringEval
 rw[Fintype.sum_sigma];simp only [Complex.re_sum]
 apply sum_congr rfl;intro d _
 apply sum_congr rfl;intro m _
 apply congrArg Complex.re
 have ha:vertexAz ⟨j,.inr i⟩=polygonAngle _ (phaseB j) i:=actual_phase_B j i
 have ht:vertexTheta q ⟨j,.inr i⟩=siteAngle q j false:=by simp[vertexTheta,siteAngle,globalOffset,sub_eq_add_neg]
 unfold laneCoeff;dsimp only;rw[ha,ht]
 cases dir <;>simp only[fullCoeff,ord,Bool.false_eq_true,if_false,if_true,Complex.real_smul,Complex.ofReal_mul] <;>ring
#print axioms analytic_ring_A
#print axioms analytic_ring_B
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
