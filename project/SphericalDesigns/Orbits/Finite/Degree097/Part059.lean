import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows518 : Fast.Chunk cfg 518 3 :=
  Fast.Band.valid (r:=14) (k:=30) (s:=2) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 3 :=
  Fast.Band.valid (r:=14) (k:=36) (s:=2) (by decide +kernel)
theorem rows524 : Fast.Chunk cfg 524 3 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
