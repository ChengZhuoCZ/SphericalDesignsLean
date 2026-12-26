import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows558 : Fast.Chunk cfg 558 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)
theorem rows559 : Fast.Chunk cfg 559 1 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=2) (by decide +kernel)
theorem rows560 : Fast.Chunk cfg 560 1 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
