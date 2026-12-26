import SphericalDesigns.Mass954.FieldDefs
import SphericalDesigns.Box954.Ports.LinearBudget
import SphericalDesigns.Box954.Ports.Raw
import SphericalDesigns.Box954.WholeStencil
import SphericalDesigns.Box954.PulseRecenter
import SphericalDesigns.Box954.Ports.Target
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel Kernel.PoleNormalization Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536
structure FixedData where
 massSol:Node→ℝ
 defectSol:Node→ℝ
 nullSol:Node→ℝ
 mass_eq:trueOperator 4 massSol=extMass
 defect_eq:trueOperator 4 defectSol=wrappedDefect
 null_eq:trueOperator 4 nullSol=wrappedPulse
 diag:1087/10^6<physRow false 0 nullSol
 off:|physRow false 503 nullSol|≤45/10^8
 base:∀c (j:Fin 504),|basicField c j massSol defectSol-(bas (classIx c) j.val:ℝ)|≤(eB:ℝ)
 pulse:∀c (j:Fin 504),|physRow c j nullSol-(wes (classIx c) j.val:ℝ)|≤(ea:ℝ)
def FixBase (D:FixedData)(c:Bool)(j:Fin 504):ℝ:=basicField c j D.massSol D.defectSol
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)(D:FixedData)
def polarValue(s:Bool):ℝ:=
 let j:=loc s 0
 (P j).X^2/(2*(mass j.val:ℝ))-(mass j.val:ℝ)/8
def prep(u:Node→ℝ)(c:Bool)(j:Fin 504):ℝ:=FixBase D c j+nonlinField P c j u
def anchorRHS(s:Bool)(u:Node→ℝ):ℝ:=polarValue P s-prep P D u false (loc s 0)
def alpha(s:Bool)(u:Node→ℝ):ℝ:=if s then
 remote (physRow false 0 D.nullSol) (physRow false 503 D.nullSol) (anchorRHS P D false u) (anchorRHS P D true u)
 else direct (physRow false 0 D.nullSol) (physRow false 503 D.nullSol) (anchorRHS P D false u) (anchorRHS P D true u)
def physicalOut(u:Node→ℝ)(c:Bool)(j:Fin 504):ℝ:=prep P D u c j+northPulse D.nullSol c j*alpha P D false u+
 southPulse D.nullSol c j*alpha P D true u
def coordOut(u:Node→ℝ)(c:Bool)(j:Fin 504):ℝ:=if !c && decide ((distIx j).val=0) then 0 else
 direction (decide (252≤j.val)) c*physicalOut P D u c j
lemma port_shape(s:Bool):(P (loc s 0)).Y=0 ∧ (targetLo:ℝ)≤polarValue P s ∧ polarValue P s≤(targetHi:ℝ):=by
 apply pole_target (loc s 0) _ (P (loc s 0)).inside
 cases s <;>rfl
lemma port_nonsing:|physRow false 503 D.nullSol| < |physRow false 0 D.nullSol|:=
 (D.off.trans_lt (by linarith only[D.diag])).trans_le (le_abs_self _)
lemma actual_poles(u:Node→ℝ)(s:Bool):physicalOut P D u false (loc s 0)=polarValue P s:=by
 let d:=physRow false 0 D.nullSol;let b:=physRow false 503 D.nullSol
 let r:=anchorRHS P D false u;let t:=anchorRHS P D true u
 have a:=two_endpoints (port_nonsing D) r t
 rw[repair_linearity (port_nonsing D),repair_linearity (port_nonsing D)] at a
 change d*direct d b r t+b*remote d b r t=r ∧ b*direct d b r t+d*remote d b r t=t at a
 cases s
 · change prep P D u false 0+d*direct d b r t+southPulse D.nullSol false 0*remote d b r t=polarValue P false
   have re:southPulse D.nullSol false 0=b:=by rw[southPulse,south_to_north];change 1*b=b;ring
   rw[re,add_assoc,a.1];change prep P D u false 0+(polarValue P false-prep P D u false 0)=polarValue P false;ring
 · change prep P D u false 503+b*direct d b r t+southPulse D.nullSol false 503*remote d b r t=polarValue P true
   have re:southPulse D.nullSol false 503=d:=by rw[southPulse,south_to_north];change 1*d=d;ring
   rw[re,add_assoc,a.2];change prep P D u false 503+(polarValue P true-prep P D u false 503)=polarValue P true;ring
lemma actual_rhs(u:Node→ℝ)(s:Bool)
 (bp:∀s,‖actualNL P false (PortCheck.slotY s)‖<385/1000+(ep:ℝ))(sm:‖u‖≤(295/100)*(ext:ℝ)):
 |anchorRHS P D s u|<63/10:=by
 have sh:=port_shape P s
 have B:=D.base false (loc s 0)
 have A:=bp s
 have n:|(actualNL P false (loc s 0)).re|≤385/1000+(ep:ℝ):=by
   apply (Complex.abs_re_le_norm _).trans;cases s <;> exact A.le
 have pos:0≤(rr 1:ℝ):=by norm_num[rr]
 have be:=((Complex.abs_re_le_norm _).trans (actual_body_bound false (loc s 0) u)).trans (mul_le_mul_of_nonneg_left sm pos)
 have h:=physical_rhs_budget s sh.2.1 sh.2.2 (b:=FixBase D false (loc s 0))
   (by cases s <;>exact B) n (by simpa only[mul_assoc] using be)
 unfold anchorRHS prep nonlinField
 rw[show ∀t b n a:ℝ,t-(b+(n+a))=t-b-n-a by intro t b n a;ring]
 exact h
lemma actual_amplitudes(u:Node→ℝ)(bp:∀s,‖actualNL P false (PortCheck.slotY s)‖<385/1000+(ep:ℝ))
 (sm:‖u‖≤(295/100)*(ext:ℝ))(s:Bool):|alpha P D s u|≤(amp:ℝ):=by
 have b:=bound_repair D.diag.le D.off (actual_rhs P D u false bp sm).le (actual_rhs P D u true bp sm).le
 cases s
 · exact b.1
 · exact b.2
#print axioms actual_poles
#print axioms actual_amplitudes
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
