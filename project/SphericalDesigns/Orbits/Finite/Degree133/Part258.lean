import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows774 : Fast.Chunk cfg 774 1 :=
  Fast.Band.valid (r:=14) (k:=38) (s:=2) (by decide +kernel)
theorem rows775 : Fast.Chunk cfg 775 1 :=
  Fast.Band.valid (r:=14) (k:=40) (s:=2) (by decide +kernel)
theorem rows776 : Fast.Chunk cfg 776 1 :=
  Fast.Band.valid (r:=14) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
