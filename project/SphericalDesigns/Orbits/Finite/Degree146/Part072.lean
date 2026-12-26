import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows216 : Fast.Chunk cfg 216 1 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=1) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 1 :=
  Fast.Band.valid (r:=1) (k:=71) (s:=1) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 1 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
