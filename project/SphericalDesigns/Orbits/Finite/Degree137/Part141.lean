import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 1 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 1 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=2) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 1 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
