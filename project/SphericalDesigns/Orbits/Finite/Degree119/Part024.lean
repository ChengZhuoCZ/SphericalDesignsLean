import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 3 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=2) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 4 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows288 : Fast.Chunk cfg 288 4 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
