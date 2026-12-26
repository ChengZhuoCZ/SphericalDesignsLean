import SphericalDesigns.Box954.Near.D113
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem piece113_0_14(j:Fin 12):part 113 z113 false (168+j.val) v1130=true:=by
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
