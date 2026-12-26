import SphericalDesigns.PolarRicTotals
import SphericalDesigns.PolarRicPhysical
import SphericalDesigns.Box954.PolarCaps
import SphericalDesigns.Box954.PrimaryTail
import SphericalDesigns.Box954.RicBins.M60B0
import SphericalDesigns.Box954.RicBins.M60B1
import SphericalDesigns.Box954.RicBins.M60B2
import SphericalDesigns.Box954.RicBins.M60B3
import SphericalDesigns.Box954.RicBins.M68B0
import SphericalDesigns.Box954.RicBins.M68B1
import SphericalDesigns.Box954.RicBins.M68B2
import SphericalDesigns.Box954.RicBins.M68B3

namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
open SphericalDesigns.Polar.RicCert
noncomputable section
set_option maxHeartbeats 900000
theorem cos_poles(j:Fin 504)(u:ℝ):
 cos (phi j (chartSign j u))=cos (localPhi j u) ∨
 cos (phi j (chartSign j u))= -cos (localPhi j u):=by
 unfold chartSign;by_cases e:252≤j.val
 · right;rw[if_pos e,←south_global_angle _ e,cos_pi_sub]
 · left
   have g:geoSlot j=j:=by apply Fin.ext;change min j.val (503-j.val)=j.val;omega
   simp only[if_neg e,localPhi,g]

private theorem ring_bin{m a b c:ℕ}(m0:60≤m)(mt:m≤953)(hab:2*a≤RicCert.Q ∧ 2*b≤RicCert.Q)
 {j:Fin 504}{u φ:ℝ}(lo:(a:ℝ)/RicCert.Q≤(1-cos (localPhi j u))/2)(hi:(1-cos (localPhi j u))/2≤(b:ℝ)/RicCert.Q)
 (p:4993/5000≤cos (localPhi j u))(cap:4993/5000≤RicCert.ztop a)(cert:RicCert.good m a b c):
 (4*(m:ℝ))^2*(∑l∈Ico m 954,‖measuredMode m (l-m) (latlon (phi j (chartSign j u)) φ)‖^2)≤((c:ℝ)/1000000)^2:=by
 rw[sum_Ico_eq_sum_range]
 apply (mul_le_mul_of_nonneg_left _ (sq_nonneg _)).trans (RicCert.accepted m0 mt cap cert)
 apply sum_le_sum;intro k hk
 simp only [Nat.add_sub_cancel_left, Nat.add_sub_cancel_right]
 exact RicCert.true_cell m0 k (by have hv:=mem_range.mp hk;omega) hab (global_sine j u) (cos_poles j u) lo hi p

theorem shell60(j:Fin 504){u φ:ℝ}(hu:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))(hd:level j.val=6):
 (4*60:ℝ)^2*(∑l∈Ico 60 954,‖measuredMode 60 (l-60) (latlon (phi j (chartSign j u)) φ)‖^2)≤(24/1000000:ℝ)^2:=by
 have ⟨lo,hi⟩:=trueCap6 j hu hd
 have p:4993/5000≤cos (localPhi j u):=by linarith only[hi]
 let v:ℝ:=(1-cos (localPhi j u))/2
 by_cases e0:v≤1812/4194304
 · apply ring_bin (a:=1770) (b:=1812) (c:=24) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m60b0
   · change 1770/4194304≤v;exact lo
   · exact e0
 by_cases e1:v≤1854/4194304
 · apply ring_bin (a:=1811) (b:=1854) (c:=24) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m60b1
   · change 1811/4194304≤v;linarith only[e0]
   · exact e1
 by_cases e2:v≤1896/4194304
 · apply ring_bin (a:=1853) (b:=1896) (c:=24) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m60b2
   · change 1853/4194304≤v;linarith only[e1]
   · exact e2
 apply ring_bin (a:=1895) (b:=1937) (c:=24) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m60b3
 · change 1895/4194304≤v;linarith only[e2]
 · exact hi
#print axioms shell60

theorem shell68(j:Fin 504){u φ:ℝ}(hu:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))(hd:level j.val=7):
 (4*68:ℝ)^2*(∑l∈Ico 68 954,‖measuredMode 68 (l-68) (latlon (phi j (chartSign j u)) φ)‖^2)≤(8/1000000:ℝ)^2:=by
 have ⟨lo,hi⟩:=trueCap7 j hu hd
 have p:4993/5000≤cos (localPhi j u):=by linarith only[hi]
 let v:ℝ:=(1-cos (localPhi j u))/2
 by_cases e0:v≤2396/4194304
 · apply ring_bin (a:=2347) (b:=2396) (c:=8) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m68b0
   · change 2347/4194304≤v;exact lo
   · exact e0
 by_cases e1:v≤2443/4194304
 · apply ring_bin (a:=2395) (b:=2443) (c:=8) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m68b1
   · change 2395/4194304≤v;linarith only[e0]
   · exact e1
 by_cases e2:v≤2491/4194304
 · apply ring_bin (a:=2442) (b:=2491) (c:=8) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m68b2
   · change 2442/4194304≤v;linarith only[e1]
   · exact e2
 apply ring_bin (a:=2490) (b:=2539) (c:=8) (by decide) (by decide) (by decide) _ _ p (by norm_num[RicCert.ztop,RicCert.Q]) m68b3
 · change 2490/4194304≤v;linarith only[e2]
 · exact hi
#print axioms shell68
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
