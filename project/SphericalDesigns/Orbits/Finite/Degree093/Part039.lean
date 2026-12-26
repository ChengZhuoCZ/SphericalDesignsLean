import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows343 : Fast.Chunk cfg 343 3 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)
theorem rows346 : Fast.Chunk cfg 346 3 :=
  Fast.Band.valid (r:=8) (k:=54) (s:=2) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 1 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
