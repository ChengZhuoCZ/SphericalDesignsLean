import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows298 : Fast.Chunk cfg 298 2 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=2) (by decide +kernel)
theorem rows300 : Fast.Chunk cfg 300 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
