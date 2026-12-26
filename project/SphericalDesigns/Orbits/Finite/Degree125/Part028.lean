import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 2 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=2) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 2 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 2 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
