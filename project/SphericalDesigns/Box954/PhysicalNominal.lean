import SphericalDesigns.Box954.PaperEquationOne
import SphericalDesigns.Box954.CosineParity
import SphericalDesigns.Mass954.SecularObservable
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.Characteristic.Direct954 SourceSolve
noncomputable section
set_option maxHeartbeats 550000
lemma actual_phase(k:ℤ)(j:Fin 504):Complex.exp (I*((k:ℝ)/954:ℝ)*(chartBase j:ℂ))=angleStage k j:=by
 unfold angleStage physicalAngle chartBase;congr 1;push_cast;ring
theorem real_linear_test (P:(j:Fin 504)→AtSite j)(D:FixedData)(u:Node→ℝ)
 (x:∀j,coordOut P D u true j=(P j).X)(y:∀j,coordOut P D u false j=(P j).Y)(k:ℤ):
 (∑j:Fin 504,Complex.exp (I*((k:ℝ)/954:ℝ)*(chartBase j:ℂ))*physicalLinear (P j) ((k:ℝ)/954)).re=
 resting k siteMass+physObs k (physicalOut P D u):=by
 have fx(j:Fin 504):= (fixed_fields P D u x y j).1
 have fy(j:Fin 504):= (fixed_fields P D u x y j).2
 unfold resting physObs;rw[Complex.re_sum,Complex.re_sum,←sum_add_distrib]
 apply sum_congr rfl;intro j _
 rw[actual_phase,←Complex.add_re]
 unfold physicalLinear
 rw[fx,fy,mul_add,show hR*((k:ℝ)/954)=((k:ℝ)/954)/2 by unfold hR;ring];rfl
theorem true_prelim(k:ℤ):resting k (fun j=>ideal j.val)+physObs k secField=preliminary954 k:=by
 rw[←sampled_preliminary]
 unfold resting physObs
 rw[Complex.re_sum,Complex.re_sum,←sum_add_distrib]
 apply sum_congr rfl;intro j _
 rw[←Complex.add_re]
 have put:Complex.exp (I*((((k:ℝ)/954)*chartBase j:ℝ):ℂ))=angleStage k j:=by rw[Complex.ofReal_mul,←mul_assoc,actual_phase]
 rw[put,mul_add];rfl
def realCloud(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(k:ℤ):ℝ:=
 ∑i:CloudVertex,Real.cos ((k:ℝ)*Real.arccos ((actualPoint q V i).val 2))
lemma actual_cos_sum(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(k:ℤ):
 (∑i:CloudVertex,Complex.exp (I*((k:ℝ)/954:ℝ)*((954*Real.arccos ((actualPoint q V i).val 2):ℝ):ℂ))).re=
 realCloud q V k:=by
 unfold realCloud;rw[Complex.re_sum];apply sum_congr rfl;intro i _
 have e (a:ℝ):I*((k:ℝ)/954:ℝ)*((954*a:ℝ):ℂ)=(((k:ℝ)*a:ℝ):ℂ)*I:=by push_cast;ring
 rw[e,Complex.exp_re];simp only[Complex.mul_re,Complex.mul_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,mul_zero,mul_one,one_mul,zero_add,add_zero,Real.exp_zero]
lemma realCloud_even(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(k:ℤ):realCloud q V (-k)=realCloud q V k:=by
 simp only[realCloud,Int.cast_neg,neg_mul,Real.cos_neg]
#print axioms real_linear_test
#print axioms true_prelim
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
