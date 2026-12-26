import SphericalDesigns.Interval.LightGeometry.B01
import SphericalDesigns.Interval.LastBlock313Meta
namespace SphereCert.Geometry
open SphereCert.Support.Seed313.Endpoint.LastBlock
set_option maxRecDepth 40000
set_option maxHeartbeats 0
def asSignedGroup (g:Ring):GroupInfo:=⟨g.q,g.r,g.a,g.b⟩
/-- Bit-for-bit equality, including the unused angles in the single-ring rows.
There is no independent choice of seeds hidden by an existence quantifier. -/
theorem source_ring_identity313:
    (Certificates.raw313.map asSignedGroup).toArray=F313.raw:=by decide
#print axioms source_ring_identity313
end SphereCert.Geometry
