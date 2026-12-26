import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 4 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows261 : Fast.Chunk cfg 261 4 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 4 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
