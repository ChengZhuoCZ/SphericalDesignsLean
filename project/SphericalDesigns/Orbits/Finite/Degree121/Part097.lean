import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows291 : Fast.Chunk cfg 291 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=2) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 1 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 1 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
