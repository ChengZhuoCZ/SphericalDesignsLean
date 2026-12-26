import SphericalDesigns.Box954.SineLanes.L00
import SphericalDesigns.Box954.SineLanes.L01
import SphericalDesigns.Box954.SineLanes.L02
import SphericalDesigns.Box954.SineLanes.L03
import SphericalDesigns.Box954.SineLanes.L04
import SphericalDesigns.Box954.SineLanes.L05
import SphericalDesigns.Box954.SineLanes.L06
import SphericalDesigns.Box954.SineLanes.L07
import SphericalDesigns.Box954.SineLanes.L08
import SphericalDesigns.Box954.SineLanes.L09
import SphericalDesigns.Box954.SineLanes.L10
import SphericalDesigns.Box954.SineLanes.L11
import SphericalDesigns.Box954.SineLanes.L12
import SphericalDesigns.Box954.SineLanes.L13
import SphericalDesigns.Box954.SineLanes.L14
import SphericalDesigns.Box954.SineLanes.L15
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
theorem all_lanes(j:Fin 504):lowCheck j.val:=by
 by_cases h0:j.val<32
 · have e:=lane0 ⟨j.val-0,by omega⟩; rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases h1:j.val<64
 · have e:=lane1 ⟨j.val-32,by omega⟩; rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases h2:j.val<96
 · have e:=lane2 ⟨j.val-64,by omega⟩; rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases h3:j.val<128
 · have e:=lane3 ⟨j.val-96,by omega⟩; rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases h4:j.val<160
 · have e:=lane4 ⟨j.val-128,by omega⟩; rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases h5:j.val<192
 · have e:=lane5 ⟨j.val-160,by omega⟩; rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases h6:j.val<224
 · have e:=lane6 ⟨j.val-192,by omega⟩; rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases h7:j.val<256
 · have e:=lane7 ⟨j.val-224,by omega⟩; rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases h8:j.val<288
 · have e:=lane8 ⟨j.val-256,by omega⟩; rwa[show 256+(j.val-256)=j.val by omega] at e
 by_cases h9:j.val<320
 · have e:=lane9 ⟨j.val-288,by omega⟩; rwa[show 288+(j.val-288)=j.val by omega] at e
 by_cases h10:j.val<352
 · have e:=lane10 ⟨j.val-320,by omega⟩; rwa[show 320+(j.val-320)=j.val by omega] at e
 by_cases h11:j.val<384
 · have e:=lane11 ⟨j.val-352,by omega⟩; rwa[show 352+(j.val-352)=j.val by omega] at e
 by_cases h12:j.val<416
 · have e:=lane12 ⟨j.val-384,by omega⟩; rwa[show 384+(j.val-384)=j.val by omega] at e
 by_cases h13:j.val<448
 · have e:=lane13 ⟨j.val-416,by omega⟩; rwa[show 416+(j.val-416)=j.val by omega] at e
 by_cases h14:j.val<480
 · have e:=lane14 ⟨j.val-448,by omega⟩; rwa[show 448+(j.val-448)=j.val by omega] at e
 have e:=lane15 ⟨j.val-480,by omega⟩; rwa[show 480+(j.val-480)=j.val by omega] at e
#print axioms all_lanes
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
