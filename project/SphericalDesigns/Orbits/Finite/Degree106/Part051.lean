import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows304 : Fast.Chunk cfg 304 2 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=1) (by decide +kernel)
theorem rows306 : Fast.Chunk cfg 306 2 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 2 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
