import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 2 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 2 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 2 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
