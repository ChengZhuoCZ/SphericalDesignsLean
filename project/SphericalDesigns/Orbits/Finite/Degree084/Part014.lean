import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows206 : Fast.Chunk cfg 206 5 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 5 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)
theorem rows216 : Fast.Chunk cfg 216 5 :=
  Fast.Band.valid (r:=2) (k:=55) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
