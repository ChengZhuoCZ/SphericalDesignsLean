import SphericalDesigns.Box954.RowBudgets
import SphericalDesigns.SourceSolve954.PhysicalAnchors
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Kernel.PoleNormalization Kernel.Characteristic.Direct954.SourceSolve
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
lemma repair_linearity{d b:ℝ}(h:|b| < |d|)(x y u v:ℝ):
 patch d b x y u v = x*direct d b u v + y*remote d b u v:=by
 unfold patch remote direct
 ring
lemma bound_repair{d b p q:ℝ}(diag:1087/10^6≤d)(off:|b|≤45/10^8)(bp:|p|≤63/10)(bq:|q|≤63/10):
 |direct d b p q|≤(amp:ℝ) ∧ |remote d b p q|≤(amp:ℝ):=by
 have dpos:0<d:=by linarith only[diag]
 have h:|b| < |d|:=by rw[abs_of_pos dpos];linarith only[diag,off]
 let a:=direct d b p q;let c:=remote d b p q
 have eq:=two_endpoints h p q
 rw[repair_linearity h,repair_linearity h] at eq
 change d*a+b*c=p ∧ b*a+d*c=q at eq
 have u1:|d*a|≤|p|+|b| * |c|:=by
  rw[←eq.1,←abs_mul];simpa only[add_sub_cancel_right] using abs_sub (d*a+b*c) (b*c)
 have u2:|d*c|≤|q|+|b| * |a|:=by
  rw[←eq.2,←abs_mul];simpa only[add_sub_cancel_left] using abs_sub (b*a+d*c) (b*a)
 rw[abs_mul,abs_of_pos dpos] at u1 u2
 have d0:0<(1087/10^6:ℝ)-45/10^8:=by norm_num
 have an:(amp:ℝ)=(63/10)/((1087/10^6:ℝ)-45/10^8):=by norm_num [amp,ea]
 change |a|≤_ ∧ |c|≤_;rw[an]
 by_cases ac:|a| ≤ |c|
 · have b':=mul_le_mul off ac (abs_nonneg a) (by norm_num)
   have d':=mul_le_mul_of_nonneg_right diag (abs_nonneg c)
   have z:|c|≤(63/10)/((1087/10^6:ℝ)-45/10^8):=(le_div_iff₀ d0).2 (by linarith only[d',b',u2,bq])
   exact ⟨ac.trans z,z⟩
 · have ac':|c| ≤ |a|:=le_of_not_ge ac
   have b':=mul_le_mul off ac' (abs_nonneg c) (by norm_num)
   have d':=mul_le_mul_of_nonneg_right diag (abs_nonneg a)
   have z:|a|≤(63/10)/((1087/10^6:ℝ)-45/10^8):=(le_div_iff₀ d0).2 (by linarith only[d',b',u1,bp])
   exact ⟨z,ac'.trans z⟩
#print axioms repair_linearity
#print axioms bound_repair
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
