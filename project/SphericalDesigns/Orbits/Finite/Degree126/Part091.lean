import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows273 : Fast.Chunk cfg 273 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows274 : Fast.Chunk cfg 274 1 :=
  Fast.Band.valid (r:=2) (k:=29) (s:=1) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 1 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
