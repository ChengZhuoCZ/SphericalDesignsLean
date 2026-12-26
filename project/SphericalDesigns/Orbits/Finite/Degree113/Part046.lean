import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows413 : Fast.Chunk cfg 413 3 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=2) (by decide +kernel)
theorem rows416 : Fast.Chunk cfg 416 3 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 3 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
