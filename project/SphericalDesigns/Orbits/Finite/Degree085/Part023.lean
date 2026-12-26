import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows324 : Fast.Chunk cfg 324 5 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=2) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 5 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 5 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
