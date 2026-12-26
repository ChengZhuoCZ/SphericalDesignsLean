import SphericalDesigns.Mass954.MirrorPoles
import SphericalDesigns.Box954.FixedFields
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 750000
set_option maxRecDepth 12000
/-- True scaled angular linear observation restricted to 504 *original*
sites. The full exterior representation is a separate theorem. -/
def physObs(k:ℤ)(f:Bool→Fin 504→ℝ):ℝ:=
 ∑j:Fin 504,(Complex.exp (I*(((k:ℝ)*physicalAngle j.val:ℝ):ℂ))*
   (I*(((k:ℝ)/954:ℝ):ℂ)*linFrequency (1/2) ((k:ℝ)/954) (f true j) (f false j))).re
lemma obsPlus(k:ℤ)(f g:Bool→Fin 504→ℝ):
 physObs k (fun c j=>f c j+g c j)=physObs k f+physObs k g:=by
 unfold physObs;rw[←sum_add_distrib];apply sum_congr rfl;intro j _
 rw[←Complex.add_re];unfold linFrequency;push_cast;ring
lemma obsMultiple(k:ℤ)(a:ℝ)(f:Bool→Fin 504→ℝ):
 physObs k (fun c j=>f c j*a)=physObs k f*a:=by
 unfold physObs;rw[Finset.sum_mul];apply sum_congr rfl;intro j _
 rw[←Complex.re_mul_ofReal];congr 1;unfold linFrequency;push_cast;ring
def reflectField(f:Bool→Fin 504→ℝ)(c:Bool)(j:Fin 504):ℝ:=poleSign c*f c (reflSite j)
def physicalRefl:Fin 504≃Fin 504:=⟨reflSite,reflSite,reflSite_id,reflSite_id⟩
lemma mirror_observable(k:ℤ)(f:Bool→Fin 504→ℝ):
 physObs k (reflectField f)=(-1:ℝ)^k*physObs k f:=by
 unfold physObs;rw[←Equiv.sum_comp physicalRefl,Finset.mul_sum]
 apply sum_congr rfl;intro j _
 change (Complex.exp (I*(((k:ℝ)*physicalAngle (reflSite j).val:ℝ):ℂ))*
   (I*(((k:ℝ)/954:ℝ):ℂ)*linFrequency (1/2) ((k:ℝ)/954) (reflectField f true (reflSite j)) (reflectField f false (reflSite j)))).re=_
 have b:((reflSite j).val:ℤ)=503-(j.val:ℤ):=by change ((503-j.val:ℕ):ℤ)=_;rw[Int.ofNat_sub (by omega)];rfl
 simp only[b,reflectField,reflSite_id,poleSign,ite_true,Bool.false_eq_true,ite_false,neg_one_mul,one_mul]
 exact correct_mirror k j.val (f true j) (f false j)
def massField (v:Node→ℝ)(c:Bool)(j:Fin 504):ℝ:=(trueMass c j+body c j v).re
def defectField(v:Node→ℝ)(c:Bool)(j:Fin 504):ℝ:=(dfield c j+body c j v).re
lemma basic_observable(k:ℤ)(v w:Node→ℝ):
 physObs k (fun c j=>basicField c j v w)=physObs k (massField v)+
   physObs k (defectField w)+(-1:ℝ)^k*physObs k (defectField w)+physObs k secField:=by
 rw[←mirror_observable,←obsPlus,←obsPlus,←obsPlus];rfl
lemma phys_nonlinear(k:ℤ)(P:(j:Fin 504)→AtSite j)(D:FixedData)(v:Node→ℝ):
 physObs k (physicalOut P D v)=physObs k (FixBase D)+
   physObs k (fun c j=>nonlinField P c j v)+
   physObs k (northPulse D.nullSol)*alpha P D false v+
   ((-1:ℝ)^k*physObs k (northPulse D.nullSol))*alpha P D true v:=by
 rw[←mirror_observable,←obsMultiple,←obsMultiple,←obsPlus,←obsPlus,←obsPlus]
 congr 1;funext c j
 simp only[physicalOut,prep,southPulse,south_to_north,reflectField,northPulse]
#print axioms mirror_observable
#print axioms phys_nonlinear
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
