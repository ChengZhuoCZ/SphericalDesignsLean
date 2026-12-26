import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows420 : Fast.Chunk cfg 420 1 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=2) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 1 :=
  Fast.Band.valid (r:=6) (k:=52) (s:=2) (by decide +kernel)
theorem rows422 : Fast.Chunk cfg 422 1 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
