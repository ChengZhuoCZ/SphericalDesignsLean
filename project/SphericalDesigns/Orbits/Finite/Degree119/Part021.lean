import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows245 : Fast.Chunk cfg 245 4 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 4 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 4 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
