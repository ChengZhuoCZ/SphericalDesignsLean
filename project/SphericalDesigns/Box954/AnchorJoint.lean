import SphericalDesigns.Box954.Ports.Anchor
import SphericalDesigns.Box954.MirrorReadout
import SphericalDesigns.Box954.ActualPoleTargets
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1200000
def loc(s:Bool)(d:Fin 58):Fin 504:=if s then ⟨503-d.val,by omega⟩ else ⟨d.val,by omega⟩
def oneSide (s:Bool)(d:Fin 58)(F:Bool→Fin 504→ℝ)(c:Bool):ℝ:=direction s c*F c (loc s d)
def northPulse (v:Node→ℝ)(c:Bool)(j:Fin 504):ℝ:=physRow c j v
def southPulse (v:Node→ℝ)(c:Bool)(j:Fin 504):ℝ:=southRow c j (mirror v)
def poleX(s:Bool)(d:Fin 58):Fin 504:=loc s d
lemma loc_refl(s:Bool)(d:Fin 58):reflSite (loc s d)=loc (!s) d:=by
 apply Fin.ext;cases s <;>dsimp[loc,reflSite] <;>omega
lemma unit_pole(c:Bool):|poleSign c|=1:=by cases c <;>norm_num[poleSign]
lemma unit_pole_sq(c:Bool):poleSign c*poleSign c=1:=by cases c <;>norm_num[poleSign]
lemma true_pulse_frame(v:Node→ℝ)(s c:Bool)(d:Fin 58):
 oneSide s d (if s then southPulse v else northPulse v) c=physRow c (loc false d) v ∧
 oneSide s d (if s then northPulse v else southPulse v) c=poleSign c*physRow c (loc true d) v:=by
 cases s
 · simp [oneSide,southPulse,northPulse,direction,south_to_north,loc_refl]
 · simp [oneSide,southPulse,northPulse,direction,south_to_north,loc_refl,←mul_assoc,unit_pole_sq]
lemma re_qabs(x:ℚ):((absR x:ℚ):ℝ)=|(x:ℝ)|:=by
 unfold absR;push_cast;rw[abs_eq_max_neg];first|rfl|exact max_comm ..
lemma signed_close{p q p₀ q₀ μ δ:ℝ}(hp:|p-p₀|≤δ)(hq:|q-q₀|≤δ):
 |(p-μ*q)-(p₀-μ*q₀)|≤(1+|μ|)*δ:=by
 rw[show p-μ*q-(p₀-μ*q₀)=(p-p₀)-μ*(q-q₀) by ring]
 apply (abs_sub ..).trans;rw[abs_mul];calc
  _≤δ+|μ| * δ:=add_le_add hp (mul_le_mul_of_nonneg_left hq (abs_nonneg _))
  _=_:=by ring
#print axioms true_pulse_frame
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
