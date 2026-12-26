import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows407 : Fast.Chunk cfg 407 3 :=
  Fast.Band.valid (r:=5) (k:=3) (s:=1) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 3 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 3 :=
  Fast.Band.valid (r:=5) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
