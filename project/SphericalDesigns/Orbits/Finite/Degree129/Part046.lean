import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows404 : Fast.Chunk cfg 404 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 3 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=2) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 3 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
