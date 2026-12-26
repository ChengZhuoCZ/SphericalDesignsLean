import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows298 : Fast.Chunk cfg 298 3 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 3 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=2) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 3 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
