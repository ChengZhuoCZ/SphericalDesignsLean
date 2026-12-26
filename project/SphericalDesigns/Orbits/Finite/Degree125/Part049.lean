import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows292 : Fast.Chunk cfg 292 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows294 : Fast.Chunk cfg 294 2 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
