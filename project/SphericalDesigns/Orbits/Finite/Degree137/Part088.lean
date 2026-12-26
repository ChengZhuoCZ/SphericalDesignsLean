import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows264 : Fast.Chunk cfg 264 1 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=2) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 1 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows266 : Fast.Chunk cfg 266 1 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
