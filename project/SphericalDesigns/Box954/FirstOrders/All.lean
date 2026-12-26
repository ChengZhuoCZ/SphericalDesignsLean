import SphericalDesigns.Box954.FirstOrders.B00
import SphericalDesigns.Box954.FirstOrders.B01
import SphericalDesigns.Box954.FirstOrders.B02
import SphericalDesigns.Box954.FirstOrders.B03
import SphericalDesigns.Box954.FirstOrders.B04
import SphericalDesigns.Box954.FirstOrders.B05
import SphericalDesigns.Box954.FirstOrders.B06
import SphericalDesigns.Box954.FirstOrders.B07
import SphericalDesigns.Box954.FirstOrders.B08
import SphericalDesigns.Box954.FirstOrders.B09
import SphericalDesigns.Box954.FirstOrders.B10
import SphericalDesigns.Box954.FirstOrders.B11
import SphericalDesigns.Box954.FirstOrders.B12
import SphericalDesigns.Box954.FirstOrders.B13
import SphericalDesigns.Box954.FirstOrders.B14
import SphericalDesigns.Box954.FirstOrders.B15
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes.FirstOrders
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
theorem all_shapes(j:Fin 504):shape j.val:=by
 by_cases h0:j.val<32
 · have g:=shard0 ⟨j.val-0,by omega⟩;rwa[show 0+(j.val-0)=j.val by omega] at g
 by_cases h1:j.val<64
 · have g:=shard1 ⟨j.val-32,by omega⟩;rwa[show 32+(j.val-32)=j.val by omega] at g
 by_cases h2:j.val<96
 · have g:=shard2 ⟨j.val-64,by omega⟩;rwa[show 64+(j.val-64)=j.val by omega] at g
 by_cases h3:j.val<128
 · have g:=shard3 ⟨j.val-96,by omega⟩;rwa[show 96+(j.val-96)=j.val by omega] at g
 by_cases h4:j.val<160
 · have g:=shard4 ⟨j.val-128,by omega⟩;rwa[show 128+(j.val-128)=j.val by omega] at g
 by_cases h5:j.val<192
 · have g:=shard5 ⟨j.val-160,by omega⟩;rwa[show 160+(j.val-160)=j.val by omega] at g
 by_cases h6:j.val<224
 · have g:=shard6 ⟨j.val-192,by omega⟩;rwa[show 192+(j.val-192)=j.val by omega] at g
 by_cases h7:j.val<256
 · have g:=shard7 ⟨j.val-224,by omega⟩;rwa[show 224+(j.val-224)=j.val by omega] at g
 by_cases h8:j.val<288
 · have g:=shard8 ⟨j.val-256,by omega⟩;rwa[show 256+(j.val-256)=j.val by omega] at g
 by_cases h9:j.val<320
 · have g:=shard9 ⟨j.val-288,by omega⟩;rwa[show 288+(j.val-288)=j.val by omega] at g
 by_cases h10:j.val<352
 · have g:=shard10 ⟨j.val-320,by omega⟩;rwa[show 320+(j.val-320)=j.val by omega] at g
 by_cases h11:j.val<384
 · have g:=shard11 ⟨j.val-352,by omega⟩;rwa[show 352+(j.val-352)=j.val by omega] at g
 by_cases h12:j.val<416
 · have g:=shard12 ⟨j.val-384,by omega⟩;rwa[show 384+(j.val-384)=j.val by omega] at g
 by_cases h13:j.val<448
 · have g:=shard13 ⟨j.val-416,by omega⟩;rwa[show 416+(j.val-416)=j.val by omega] at g
 by_cases h14:j.val<480
 · have g:=shard14 ⟨j.val-448,by omega⟩;rwa[show 448+(j.val-448)=j.val by omega] at g
 have g:=shard15 ⟨j.val-480,by omega⟩;rwa[show 480+(j.val-480)=j.val by omega] at g
#print axioms all_shapes
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes.FirstOrders
