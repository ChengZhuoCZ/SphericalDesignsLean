import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows306 : Fast.Chunk cfg 306 5 :=
  Fast.Band.valid (r:=4) (k:=15) (s:=1) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 5 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows316 : Fast.Chunk cfg 316 5 :=
  Fast.Band.valid (r:=4) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
