import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows408 : Fast.Chunk cfg 408 1 :=
  Fast.Band.valid (r:=2) (k:=121) (s:=1) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 1 :=
  Fast.Band.valid (r:=2) (k:=122) (s:=1) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 1 :=
  Fast.Band.valid (r:=2) (k:=123) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
