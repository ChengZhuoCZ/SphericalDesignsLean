import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows269 : Fast.Chunk cfg 269 2 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=2) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 2 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows273 : Fast.Chunk cfg 273 2 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
