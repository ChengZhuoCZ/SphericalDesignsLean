import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows328 : Fast.Chunk cfg 328 6 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 6 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 1 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
