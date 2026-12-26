import SphericalDesigns.Box954.Near.D032
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem piece32_0_13(j:Fin 2):part 32 z32 false (156+j.val) v320=true:=by
 by_cases w:j.val=0
 · rw[w];decide +kernel
 have w:j.val=1:=by omega
 rw[w];decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
