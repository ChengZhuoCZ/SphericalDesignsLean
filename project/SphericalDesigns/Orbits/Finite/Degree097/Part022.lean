import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows195 : Fast.Chunk cfg 195 3 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)
theorem rows198 : Fast.Chunk cfg 198 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)
theorem rows201 : Fast.Chunk cfg 201 3 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
