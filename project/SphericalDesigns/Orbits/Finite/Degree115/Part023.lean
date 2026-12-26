import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows265 : Fast.Chunk cfg 265 4 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 4 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows273 : Fast.Chunk cfg 273 4 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
