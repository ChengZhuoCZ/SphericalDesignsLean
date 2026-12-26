import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows273 : Fast.Chunk cfg 273 1 :=
  Fast.Band.valid (r:=2) (k:=22) (s:=1) (by decide +kernel)
theorem rows274 : Fast.Chunk cfg 274 1 :=
  Fast.Band.valid (r:=2) (k:=23) (s:=1) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 1 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
