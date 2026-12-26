import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows455 : Fast.Chunk cfg 455 2 :=
  Fast.Band.valid (r:=7) (k:=72) (s:=2) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 2 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=2) (by decide +kernel)
theorem rows459 : Fast.Chunk cfg 459 2 :=
  Fast.Band.valid (r:=7) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
