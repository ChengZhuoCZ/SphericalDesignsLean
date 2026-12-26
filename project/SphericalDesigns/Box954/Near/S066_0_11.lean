import SphericalDesigns.Box954.Near.D066
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem piece66_0_11(j:Fin 2):part 66 z66 false (132+j.val) v660=true:=by
 by_cases w:j.val=0
 · rw[w];decide +kernel
 have w:j.val=1:=by omega
 rw[w];decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
