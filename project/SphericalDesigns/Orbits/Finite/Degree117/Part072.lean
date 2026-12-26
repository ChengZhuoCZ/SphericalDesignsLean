import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows216 : Fast.Chunk cfg 216 1 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=2) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 1 :=
  Fast.Band.valid (r:=3) (k:=94) (s:=2) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 1 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
