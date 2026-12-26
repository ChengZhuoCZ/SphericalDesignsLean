import SphericalDesigns.SourceSolve954.Rows
import SphericalDesigns.LatitudeExteriorRealFormula
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Complex Real Full
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 300000
private lemma gauge_real(row:ℤ)(v:Node→ℝ)(c:Bool)(k:ℤ):
 conj (liftInput row v c k)=liftInput row v c k:=by
 unfold liftInput;split <;>simp
private lemma coef_real(r c:Bool)(k:ℤ):conj (genuine r c k)=genuine r c k:=by
 have p:=Operator.true_parameters 4
 have lt:Operator.realRatio 4<Real.pi:=by linarith only[p.2.1,Real.pi_gt_three]
 rw[genuine,physical_scalar r c p.1 lt,Complex.conj_ofReal]
theorem action_real(r c:Bool)(row:ℤ)(v:Node→ℝ):
 conj (action r c (liftInput row v c))=action r c (liftInput row v c):=by
 unfold action;rw[Complex.conj_tsum];apply tsum_congr;intro k;rw[map_mul,coef_real,gauge_real]
theorem true_body_real(r:Bool)(row:ℤ)(v:Node→ℝ):
 (((body r row v).re:ℝ):ℂ)=body r row v:=by
 have h:conj (body r row v)=body r row v:=by unfold body;rw[map_add,action_real,action_real]
 have e:=congrArg Complex.im h;simp only[Complex.conj_im] at e
 apply Complex.ext
 · simp
 · simp only[Complex.ofReal_im];linarith only[e]
#print axioms true_body_real
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
