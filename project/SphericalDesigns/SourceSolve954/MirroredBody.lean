import SphericalDesigns.SourceSolve954.PoleReflection
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Full Finset
noncomputable section
set_option maxHeartbeats 1450000
set_option maxRecDepth 24000
theorem reflect_lookup (r k:ℤ)(c:Bool):
 lookupN (503-r) c (flipK k)= (lookupN r c k).map other:=by
 let z:ℤ:=(r-k)%1009
 have lo:0≤z:=Int.emod_nonneg _ (by decide)
 have hi:z<1009:=Int.emod_lt_of_pos _ (by decide)
 have rewriteK:(503-r-flipK k)%1009=(504-z)%1009:=by
  dsimp[z];rw[Int.sub_emod_emod];unfold flipK;congr 1;ring
 unfold lookupN;rw[rewriteK]
 change (if h:((504-z)%1009).toNat<middle 4+250 then some (given c ⟨_,h⟩) else none)=
  (if h:z.toNat<middle 4+250 then some (given c ⟨_,h⟩) else none).map other
 have m:=g_id
 by_cases cut:z≤504
 · rw[Int.emod_eq_of_lt (by omega) (by omega),dif_pos (by omega),dif_pos (by omega)]
   simp only[Option.map_some];congr 1;apply distinct_coords
   · rw[other_sector];simp[ given_inverse ]
   · rw[other_site,(given_inverse ..).2,(given_inverse ..).2];change (504-z).toNat=504-z.toNat;omega
 · have em:(504-z)%1009=1513-z:=by omega
   rw[em,dif_neg (by omega),dif_neg (by omega)];rfl
theorem lookup_sector {r k:ℤ}{c:Bool}{i:Node}(h:lookupN r c k=some i):sector i=c:=by
 unfold lookupN at h;dsimp only at h;split at h
 · injection h with e;rw[←e];exact (given_inverse ..).1
 · contradiction
theorem real_mirror_input (r k:ℤ)(c:Bool)(u:Node→ℝ):
 liftInput (503-r) (mirror u) c (flipK k)=(poleSign c:ℂ)*liftInput r u c k:=by
 unfold liftInput;rw[reflect_lookup];cases h:lookupN r c k with
 | none=>simp
 | some i=>
  simp only[Option.map_some,mirror,other_id]
  have sc:=lookup_sector h
  rw[←ofReal_mul];congr 1;unfold orient;rw[other_sector,other_id,sc]
  calc
   _=(sgn (other i)*sgn (other i))*(poleSign c*(sgn i*u i)):=by ring
   _=_:=by rw[ss];ring
theorem action_mirror (r k:ℤ)(c b:Bool)(u:Node→ℝ):
 genuine c b (flipK k)*liftInput (503-r) (mirror u) b (flipK k)=
 (poleSign c:ℂ)*(genuine c b k*liftInput r u b k):=by
 have a:=Operator.true_parameters 4
 unfold genuine
 rw[real_mirror_input,show flipK k= -k-1 from rfl,actual_flip _ _ a.1 (by linarith[pi_gt_three,a.2.1])]
 push_cast
 cases b <;>cases c <;>simp [poleSign] <;>ring
theorem flip_body(c:Bool)(r:ℤ)(u:Node→ℝ):body c (503-r) (mirror u)=(poleSign c:ℂ)*body c r u:=by
 have e(b:Bool):
   action c b (liftInput (503-r) (mirror u) b)=(poleSign c:ℂ)*action c b (liftInput r u b):=by
  unfold action;rw[←reflK.tsum_eq (fun k=>genuine c b k*liftInput (503-r) (mirror u) b k),←tsum_mul_left]
  exact tsum_congr (fun k=>action_mirror r k c b u)
 unfold body;rw[e,e,mul_add]
#print axioms flip_body
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
