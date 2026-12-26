import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows472 : Fast.Chunk cfg 472 3 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=2) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 3 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 3 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
