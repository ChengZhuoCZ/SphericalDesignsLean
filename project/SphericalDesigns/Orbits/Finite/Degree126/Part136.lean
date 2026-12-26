import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows408 : Fast.Chunk cfg 408 1 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=1) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 1 :=
  Fast.Band.valid (r:=3) (k:=53) (s:=1) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 1 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
