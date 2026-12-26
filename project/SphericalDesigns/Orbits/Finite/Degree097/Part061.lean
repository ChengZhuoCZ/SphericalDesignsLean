import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows536 : Fast.Chunk cfg 536 3 :=
  Fast.Band.valid (r:=15) (k:=24) (s:=2) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 3 :=
  Fast.Band.valid (r:=15) (k:=30) (s:=2) (by decide +kernel)
theorem rows542 : Fast.Chunk cfg 542 1 :=
  Fast.Band.valid (r:=15) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
