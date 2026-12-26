import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.AnchorJoint
import SphericalDesigns.Box954.RemoteAnchors
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1150000
set_option maxRecDepth 65536
def samePulse(s:Bool)(v:Node→ℝ):Bool→Fin 504→ℝ:=if s then southPulse v else northPulse v
def otherPulse(s:Bool)(v:Node→ℝ):Bool→Fin 504→ℝ:=if s then northPulse v else southPulse v
def myC(r:Fin 116):Fin 2:=⟨rowC r.val,by unfold rowC;split <;>decide⟩
def myD(r:Fin 116):Fin 58:=⟨rowD r.val,Nat.mod_lt _ (by decide)⟩
lemma same_class(r:Fin 116):classIx (decide (r.val<58))=rowC r.val:=by simp[classIx,rowC]
def deltaPulse(s:Bool)(F:Bool→Fin 504→ℝ)(r:Fin 116):ℝ:=
 oneSide s (myD r) F (decide (r.val<58))-(muQ r.val:ℝ)*oneSide s 0 F false
lemma same_recenter(s:Bool)(v:Node→ℝ)(r:Fin 116)
 (close:∀c (j:Fin 504),|physRow c j v-(wes (classIx c) j.val:ℝ)|≤(ea:ℝ)):
 |deltaPulse s (samePulse s v) r-((wes (rowC r.val) (rowD r.val):ℝ)-(muQ r.val:ℝ)*(wes 1 0:ℝ))|
 ≤(1+|(muQ r.val:ℝ)|)*(ea:ℝ):=by
 unfold deltaPulse samePulse;rw[(true_pulse_frame v s _ _).1,(true_pulse_frame v s _ _).1]
 have q:=signed_close (μ:=(muQ r.val:ℝ)) (close (decide (r.val<58)) (loc false (myD r))) (close false (loc false 0))
 simpa only[same_class] using q
lemma remote_recenter(s:Bool)(v:Node→ℝ)(r:Fin 116)
 (close:∀c (j:Fin 504),|physRow c j v-(wes (classIx c) j.val:ℝ)|≤(ea:ℝ)):
 |deltaPulse s (otherPulse s v) r|≤(1+|(muQ r.val:ℝ)|)*(ea:ℝ):=by
 let c:=decide (r.val<58)
 let μ:ℝ:=muQ r.val
 have zeroC:=remote_centers_zero (myC r) (myD r)
 have zeroY:=remote_centers_zero (1:Fin 2) (0:Fin 58)
 have q:=close c (loc true (myD r))
 have y:=close false (loc true 0)
 change |physRow c (loc true (myD r)) v-(wes (classIx c) (503-rowD r.val):ℝ)|≤_ at q
 change |physRow false (loc true 0) v-(wes 1 503:ℝ)|≤_ at y
 change wes (rowC r.val) (503-rowD r.val)=0 at zeroC
 change wes 1 503=0 at zeroY
 rw[show classIx c=rowC r.val from same_class r,zeroC,Rat.cast_zero,sub_zero] at q
 rw[zeroY,Rat.cast_zero,sub_zero] at y
 unfold deltaPulse otherPulse;rw[(true_pulse_frame v s _ _).2,(true_pulse_frame v s _ _).2]
 apply (abs_sub ..).trans
 rw[abs_mul,abs_mul μ,abs_mul (poleSign false),unit_pole,unit_pole,one_mul,one_mul]
 linarith only[q,mul_le_mul_of_nonneg_left y (abs_nonneg μ)]
/-- A reflected X row has the opposite sign on its remote pulse. This
does not justify merely dropping its true response: all 116 tabulated
remote entries are exactly zero, and both true residuals still cost ea. -/
theorem joint_pulse_enclosure(s:Bool)(v:Node→ℝ)(r:Fin 116)
 (close:∀c (j:Fin 504),|physRow c j v-(wes (classIx c) j.val:ℝ)|≤(ea:ℝ))
 (a b:ℝ)(ha:|a|≤(amp:ℝ))(hb:|b|≤(amp:ℝ)):
 |deltaPulse s (samePulse s v) r*a+deltaPulse s (otherPulse s v) r*b|≤(anchorBudgetQ r.val:ℝ):=by
 have P:=same_recenter s v r close
 have Q:=remote_recenter s v r close
 let δ:ℝ:=(1+|(muQ r.val:ℝ)|)*(ea:ℝ)
 have h:=anchor_row P (by simpa only[sub_zero] using Q :|deltaPulse s (otherPulse s v) r-(0:ℝ)|≤δ) ha hb (by norm_num[amp,ea])
 have z:=remote_centers_zero (myC r) (myD r)
 have p:=remote_centers_zero (1:Fin 2) (0:Fin 58)
 change wes (rowC r.val) (503-rowD r.val)=0 at z;change wes 1 503=0 at p
 unfold anchorBudgetQ;dsimp only;rw[z,p,mul_zero,sub_zero]
 simp only[Rat.cast_add,Rat.cast_mul,re_qabs,Rat.cast_sub,Rat.cast_zero,Rat.cast_ofNat,abs_zero,add_zero] at h ⊢
 apply h.trans_eq;dsimp only[δ];ring
#print axioms joint_pulse_enclosure
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
