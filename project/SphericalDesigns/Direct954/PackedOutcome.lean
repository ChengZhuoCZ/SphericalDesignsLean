import SphericalDesigns.Direct954.Words
import SphericalDesigns.Direct954.Carry
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open SphereCert.Radix
set_option maxRecDepth 20000
set_option maxHeartbeats 1200000
def packedOk (i:ℕ):Bool:=decide (100*rowL1 halfWord 250 (packedR i tword)≤2^74 ∧ 100*qrow i≤271*2^26)
theorem checked_row (w:∀i:Fin 250,samplePack i=tword i)
 (i:Fin 250)(p:packedOk i=true):residualOk i=true:=by
 have h:100*rowL1 halfWord 250 (packedR i tword)≤2^74 ∧ 100*qrow i≤271*2^26:= of_decide_eq_true p
 have p1: packedR i samplePack=packedR i tword:=by
  have md: (List.range 64).map (fun j=>U i j*samplePack (slot j)) =
     (List.range 64).map (fun j=>U i j*tword (slot j)):=by
    apply List.map_congr_left;intro j hj
    have hj':j<64:=List.mem_range.mp hj
    have sj:slot j<250:=by unfold slot;split_ifs <;> omega
    exact congrArg (fun z=>U i j*z) (w ⟨slot j,sj⟩)
  unfold packedR; rw[md,w i]
 have x:=packed_norm i (fun j hj=>carry_bound i ⟨j,hj⟩ h.2)
 rw[p1] at x;exact decide_eq_true ⟨x ▸ h.1,h.2⟩
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
