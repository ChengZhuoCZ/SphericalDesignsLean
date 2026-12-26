import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 1 :=
  Fast.Band.valid (r:=6) (k:=86) (s:=2) (by decide +kernel)
theorem rows412 : Fast.Chunk cfg 412 1 :=
  Fast.Band.valid (r:=6) (k:=88) (s:=2) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 1 :=
  Fast.Band.valid (r:=6) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
