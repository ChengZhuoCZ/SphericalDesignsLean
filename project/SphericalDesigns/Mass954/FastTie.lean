import SphericalDesigns.Mass954.T00
import SphericalDesigns.Mass954.T01
import SphericalDesigns.Mass954.T02
import SphericalDesigns.Mass954.T03
import SphericalDesigns.Mass954.T04
import SphericalDesigns.Mass954.T05
import SphericalDesigns.Mass954.T06
import SphericalDesigns.Mass954.T07
import SphericalDesigns.Mass954.T08
import SphericalDesigns.Mass954.T09
import SphericalDesigns.Mass954.T10
import SphericalDesigns.Mass954.T11
import SphericalDesigns.Mass954.T12
import SphericalDesigns.Mass954.T13
import SphericalDesigns.Mass954.T14
import SphericalDesigns.Mass954.T15
import Mathlib.Data.Int.Basic
set_option maxRecDepth 65536
set_option maxHeartbeats 2000000
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
theorem all_complements (j:Fin 505):compP j.val:=by
 by_cases b0:j.val<32
 · have e:=compP00 ⟨j.val-0,by omega⟩; rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases b1:j.val<64
 · have e:=compP01 ⟨j.val-32,by omega⟩; rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases b2:j.val<96
 · have e:=compP02 ⟨j.val-64,by omega⟩; rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases b3:j.val<128
 · have e:=compP03 ⟨j.val-96,by omega⟩; rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases b4:j.val<160
 · have e:=compP04 ⟨j.val-128,by omega⟩; rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases b5:j.val<192
 · have e:=compP05 ⟨j.val-160,by omega⟩; rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases b6:j.val<224
 · have e:=compP06 ⟨j.val-192,by omega⟩; rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases b7:j.val<256
 · have e:=compP07 ⟨j.val-224,by omega⟩; rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases b8:j.val<288
 · have e:=compP08 ⟨j.val-256,by omega⟩; rwa[show 256+(j.val-256)=j.val by omega] at e
 by_cases b9:j.val<320
 · have e:=compP09 ⟨j.val-288,by omega⟩; rwa[show 288+(j.val-288)=j.val by omega] at e
 by_cases b10:j.val<352
 · have e:=compP10 ⟨j.val-320,by omega⟩; rwa[show 320+(j.val-320)=j.val by omega] at e
 by_cases b11:j.val<384
 · have e:=compP11 ⟨j.val-352,by omega⟩; rwa[show 352+(j.val-352)=j.val by omega] at e
 by_cases b12:j.val<416
 · have e:=compP12 ⟨j.val-384,by omega⟩; rwa[show 384+(j.val-384)=j.val by omega] at e
 by_cases b13:j.val<448
 · have e:=compP13 ⟨j.val-416,by omega⟩; rwa[show 416+(j.val-416)=j.val by omega] at e
 by_cases b14:j.val<480
 · have e:=compP14 ⟨j.val-448,by omega⟩; rwa[show 448+(j.val-448)=j.val by omega] at e
 by_cases b15:j.val<505
 · have e:=compP15 ⟨j.val-480,by omega⟩; rwa[show 480+(j.val-480)=j.val by omega] at e
 omega
theorem all_populations : (pop 251=2832 ∧ pop 252=2834) ∧ ∀j:Fin 504,popP j.val:=by
 constructor
 · decide +kernel
 · intro j
   by_cases b0:j.val<32
   · have e:=popP00 ⟨j.val-0,by omega⟩; rwa[show 0+(j.val-0)=j.val by omega] at e
   by_cases b1:j.val<64
   · have e:=popP01 ⟨j.val-32,by omega⟩; rwa[show 32+(j.val-32)=j.val by omega] at e
   by_cases b2:j.val<96
   · have e:=popP02 ⟨j.val-64,by omega⟩; rwa[show 64+(j.val-64)=j.val by omega] at e
   by_cases b3:j.val<128
   · have e:=popP03 ⟨j.val-96,by omega⟩; rwa[show 96+(j.val-96)=j.val by omega] at e
   by_cases b4:j.val<160
   · have e:=popP04 ⟨j.val-128,by omega⟩; rwa[show 128+(j.val-128)=j.val by omega] at e
   by_cases b5:j.val<192
   · have e:=popP05 ⟨j.val-160,by omega⟩; rwa[show 160+(j.val-160)=j.val by omega] at e
   by_cases b6:j.val<224
   · have e:=popP06 ⟨j.val-192,by omega⟩; rwa[show 192+(j.val-192)=j.val by omega] at e
   by_cases b7:j.val<256
   · have e:=popP07 ⟨j.val-224,by omega⟩; rwa[show 224+(j.val-224)=j.val by omega] at e
   by_cases b8:j.val<288
   · have e:=popP08 ⟨j.val-256,by omega⟩; rwa[show 256+(j.val-256)=j.val by omega] at e
   by_cases b9:j.val<320
   · have e:=popP09 ⟨j.val-288,by omega⟩; rwa[show 288+(j.val-288)=j.val by omega] at e
   by_cases b10:j.val<352
   · have e:=popP10 ⟨j.val-320,by omega⟩; rwa[show 320+(j.val-320)=j.val by omega] at e
   by_cases b11:j.val<384
   · have e:=popP11 ⟨j.val-352,by omega⟩; rwa[show 352+(j.val-352)=j.val by omega] at e
   by_cases b12:j.val<416
   · have e:=popP12 ⟨j.val-384,by omega⟩; rwa[show 384+(j.val-384)=j.val by omega] at e
   by_cases b13:j.val<448
   · have e:=popP13 ⟨j.val-416,by omega⟩; rwa[show 416+(j.val-416)=j.val by omega] at e
   by_cases b14:j.val<480
   · have e:=popP14 ⟨j.val-448,by omega⟩; rwa[show 448+(j.val-448)=j.val by omega] at e
   by_cases b15:j.val<504
   · have e:=popP15 ⟨j.val-480,by omega⟩; rwa[show 480+(j.val-480)=j.val by omega] at e
   omega
#print axioms all_complements
#print axioms all_populations
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
