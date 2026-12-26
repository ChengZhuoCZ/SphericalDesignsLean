import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows209 : Fast.Chunk cfg 209 4 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows213 : Fast.Chunk cfg 213 4 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 4 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
