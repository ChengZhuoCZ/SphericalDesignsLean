import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows269 : Fast.Chunk cfg 269 2 :=
  Fast.Band.valid (r:=2) (k:=38) (s:=1) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=1) (by decide +kernel)
theorem rows273 : Fast.Chunk cfg 273 2 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
