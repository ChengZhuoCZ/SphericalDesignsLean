import SphericalDesigns.Box954.Near.D047
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem piece47_0_14(j:Fin 5):part 47 z47 false (168+j.val) v470=true:=by
 by_cases w:j.val=0
 · rw[w];decide +kernel
 by_cases w:j.val=1
 · rw[w];decide +kernel
 by_cases w:j.val=2
 · rw[w];decide +kernel
 by_cases w:j.val=3
 · rw[w];decide +kernel
 have w:j.val=4:=by omega
 rw[w];decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
