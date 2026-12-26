import SphericalDesigns.Box954.Near.D034
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem piece34_0_13(j:Fin 4):part 34 z34 false (156+j.val) v340=true:=by
 by_cases w:j.val=0
 · rw[w];decide +kernel
 by_cases w:j.val=1
 · rw[w];decide +kernel
 by_cases w:j.val=2
 · rw[w];decide +kernel
 have w:j.val=3:=by omega
 rw[w];decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
