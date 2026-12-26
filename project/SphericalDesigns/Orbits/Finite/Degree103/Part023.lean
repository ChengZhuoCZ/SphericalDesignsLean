import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows328 : Fast.Chunk cfg 328 5 :=
  Fast.Band.valid (r:=9) (k:=10) (s:=2) (by decide +kernel)
theorem rows333 : Fast.Chunk cfg 333 5 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=2) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
