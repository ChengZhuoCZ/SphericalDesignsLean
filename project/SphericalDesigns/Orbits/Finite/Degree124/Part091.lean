import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows273 : Fast.Chunk cfg 273 1 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=1) (by decide +kernel)
theorem rows274 : Fast.Chunk cfg 274 1 :=
  Fast.Band.valid (r:=2) (k:=33) (s:=1) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 1 :=
  Fast.Band.valid (r:=2) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
