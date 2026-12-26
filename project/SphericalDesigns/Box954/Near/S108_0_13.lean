import SphericalDesigns.Box954.Near.D108
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem piece108_0_13(j:Fin 12):part 108 z108 false (156+j.val) v1080=true:=by
 by_cases w:j.val=0
 · rw[w];decide +kernel
 by_cases w:j.val=1
 · rw[w];decide +kernel
 by_cases w:j.val=2
 · rw[w];decide +kernel
 by_cases w:j.val=3
 · rw[w];decide +kernel
 by_cases w:j.val=4
 · rw[w];decide +kernel
 by_cases w:j.val=5
 · rw[w];decide +kernel
 by_cases w:j.val=6
 · rw[w];decide +kernel
 by_cases w:j.val=7
 · rw[w];decide +kernel
 by_cases w:j.val=8
 · rw[w];decide +kernel
 by_cases w:j.val=9
 · rw[w];decide +kernel
 by_cases w:j.val=10
 · rw[w];decide +kernel
 have w:j.val=11:=by omega
 rw[w];decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
