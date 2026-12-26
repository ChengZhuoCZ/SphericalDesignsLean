import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows485 : Fast.Chunk cfg 485 3 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows488 : Fast.Chunk cfg 488 3 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=2) (by decide +kernel)
theorem rows491 : Fast.Chunk cfg 491 3 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
