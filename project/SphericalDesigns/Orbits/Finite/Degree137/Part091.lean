import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows273 : Fast.Chunk cfg 273 1 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=2) (by decide +kernel)
theorem rows274 : Fast.Chunk cfg 274 1 :=
  Fast.Band.valid (r:=4) (k:=34) (s:=2) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 1 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
