import SphericalDesigns.Box954.Near.D102
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem piece102_0_14(j:Fin 2):part 102 z102 false (168+j.val) v1020=true:=by
 by_cases w:j.val=0
 · rw[w];decide +kernel
 have w:j.val=1:=by omega
 rw[w];decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
