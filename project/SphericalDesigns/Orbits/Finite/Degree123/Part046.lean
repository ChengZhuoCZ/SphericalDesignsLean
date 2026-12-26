import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows404 : Fast.Chunk cfg 404 3 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 3 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 3 :=
  Fast.Band.valid (r:=8) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
