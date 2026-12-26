import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows498 : Fast.Chunk cfg 498 1 :=
  Fast.Band.valid (r:=3) (k:=112) (s:=1) (by decide +kernel)
theorem rows499 : Fast.Chunk cfg 499 1 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows500 : Fast.Chunk cfg 500 1 :=
  Fast.Band.valid (r:=4) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
