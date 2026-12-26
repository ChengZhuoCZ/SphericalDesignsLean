import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows774 : Fast.Chunk cfg 774 1 :=
  Fast.Band.valid (r:=6) (k:=85) (s:=1) (by decide +kernel)
theorem rows775 : Fast.Chunk cfg 775 1 :=
  Fast.Band.valid (r:=6) (k:=86) (s:=1) (by decide +kernel)
theorem rows776 : Fast.Chunk cfg 776 1 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
