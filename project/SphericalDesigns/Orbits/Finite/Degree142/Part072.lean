import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows216 : Fast.Chunk cfg 216 1 :=
  Fast.Band.valid (r:=1) (k:=74) (s:=1) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 1 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 1 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
