import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows407 : Fast.Chunk cfg 407 2 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 2 :=
  Fast.Band.valid (r:=6) (k:=76) (s:=2) (by decide +kernel)
theorem rows411 : Fast.Chunk cfg 411 2 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
