import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65000
/-- Both physical channels have genuinely vanishing *tabulated* remote
pulse on the tight 58 rows. Their true values retain the nonzero error ea. -/
theorem remote_centers_zero (c:Fin 2)(d:Fin 58):wes c.val (503-d.val)=0:=by
 revert c d;decide +kernel
#print axioms remote_centers_zero
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
