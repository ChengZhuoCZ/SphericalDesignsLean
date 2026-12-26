import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows269 : Fast.Chunk cfg 269 2 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows273 : Fast.Chunk cfg 273 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
