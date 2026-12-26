import Mathlib.Data.Int.Basic
import SphericalDesigns.Mass954.M00
import SphericalDesigns.Mass954.M01
import SphericalDesigns.Mass954.M02
import SphericalDesigns.Mass954.M03
import SphericalDesigns.Mass954.M04
import SphericalDesigns.Mass954.M05
import SphericalDesigns.Mass954.M06
import SphericalDesigns.Mass954.M07
import SphericalDesigns.Mass954.M08
import SphericalDesigns.Mass954.M09
import SphericalDesigns.Mass954.M10
import SphericalDesigns.Mass954.M11
import SphericalDesigns.Mass954.M12
import SphericalDesigns.Mass954.M13
import SphericalDesigns.Mass954.M14
import SphericalDesigns.Mass954.M15
set_option maxRecDepth 65536
set_option maxHeartbeats 2000000
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
theorem okPopAll (j:Fin 504):okPop j.val:=by
 by_cases h0:j.val<32
 · have e:=okPop00 ⟨j.val-0,by omega⟩; rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases h1:j.val<64
 · have e:=okPop01 ⟨j.val-32,by omega⟩; rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases h2:j.val<96
 · have e:=okPop02 ⟨j.val-64,by omega⟩; rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases h3:j.val<128
 · have e:=okPop03 ⟨j.val-96,by omega⟩; rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases h4:j.val<160
 · have e:=okPop04 ⟨j.val-128,by omega⟩; rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases h5:j.val<192
 · have e:=okPop05 ⟨j.val-160,by omega⟩; rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases h6:j.val<224
 · have e:=okPop06 ⟨j.val-192,by omega⟩; rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases h7:j.val<256
 · have e:=okPop07 ⟨j.val-224,by omega⟩; rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases h8:j.val<288
 · have e:=okPop08 ⟨j.val-256,by omega⟩; rwa[show 256+(j.val-256)=j.val by omega] at e
 by_cases h9:j.val<320
 · have e:=okPop09 ⟨j.val-288,by omega⟩; rwa[show 288+(j.val-288)=j.val by omega] at e
 by_cases h10:j.val<352
 · have e:=okPop10 ⟨j.val-320,by omega⟩; rwa[show 320+(j.val-320)=j.val by omega] at e
 by_cases h11:j.val<384
 · have e:=okPop11 ⟨j.val-352,by omega⟩; rwa[show 352+(j.val-352)=j.val by omega] at e
 by_cases h12:j.val<416
 · have e:=okPop12 ⟨j.val-384,by omega⟩; rwa[show 384+(j.val-384)=j.val by omega] at e
 by_cases h13:j.val<448
 · have e:=okPop13 ⟨j.val-416,by omega⟩; rwa[show 416+(j.val-416)=j.val by omega] at e
 by_cases h14:j.val<480
 · have e:=okPop14 ⟨j.val-448,by omega⟩; rwa[show 448+(j.val-448)=j.val by omega] at e
 by_cases h15:j.val<504
 · have e:=okPop15 ⟨j.val-480,by omega⟩; rwa[show 480+(j.val-480)=j.val by omega] at e
 omega
theorem okPrefAll (j:Fin 505):okPref j.val:=by
 by_cases h0:j.val<32
 · have e:=okPref00 ⟨j.val-0,by omega⟩; rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases h1:j.val<64
 · have e:=okPref01 ⟨j.val-32,by omega⟩; rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases h2:j.val<96
 · have e:=okPref02 ⟨j.val-64,by omega⟩; rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases h3:j.val<128
 · have e:=okPref03 ⟨j.val-96,by omega⟩; rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases h4:j.val<160
 · have e:=okPref04 ⟨j.val-128,by omega⟩; rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases h5:j.val<192
 · have e:=okPref05 ⟨j.val-160,by omega⟩; rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases h6:j.val<224
 · have e:=okPref06 ⟨j.val-192,by omega⟩; rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases h7:j.val<256
 · have e:=okPref07 ⟨j.val-224,by omega⟩; rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases h8:j.val<288
 · have e:=okPref08 ⟨j.val-256,by omega⟩; rwa[show 256+(j.val-256)=j.val by omega] at e
 by_cases h9:j.val<320
 · have e:=okPref09 ⟨j.val-288,by omega⟩; rwa[show 288+(j.val-288)=j.val by omega] at e
 by_cases h10:j.val<352
 · have e:=okPref10 ⟨j.val-320,by omega⟩; rwa[show 320+(j.val-320)=j.val by omega] at e
 by_cases h11:j.val<384
 · have e:=okPref11 ⟨j.val-352,by omega⟩; rwa[show 352+(j.val-352)=j.val by omega] at e
 by_cases h12:j.val<416
 · have e:=okPref12 ⟨j.val-384,by omega⟩; rwa[show 384+(j.val-384)=j.val by omega] at e
 by_cases h13:j.val<448
 · have e:=okPref13 ⟨j.val-416,by omega⟩; rwa[show 416+(j.val-416)=j.val by omega] at e
 by_cases h14:j.val<480
 · have e:=okPref14 ⟨j.val-448,by omega⟩; rwa[show 448+(j.val-448)=j.val by omega] at e
 by_cases h15:j.val<505
 · have e:=okPref15 ⟨j.val-480,by omega⟩; rwa[show 480+(j.val-480)=j.val by omega] at e
 omega
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
