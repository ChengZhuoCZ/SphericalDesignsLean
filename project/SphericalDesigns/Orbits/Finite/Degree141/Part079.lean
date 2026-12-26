import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows237 : Fast.Chunk cfg 237 1 :=
  Fast.Band.valid (r:=3) (k:=62) (s:=2) (by decide +kernel)
theorem rows238 : Fast.Chunk cfg 238 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 1 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
