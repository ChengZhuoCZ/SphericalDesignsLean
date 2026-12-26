import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows554 : Fast.Chunk cfg 554 2 :=
  Fast.Band.valid (r:=5) (k:=70) (s:=1) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 1 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=1) (by decide +kernel)
theorem rows557 : Fast.Chunk cfg 557 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
