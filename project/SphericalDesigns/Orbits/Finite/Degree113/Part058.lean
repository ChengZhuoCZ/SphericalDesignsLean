import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows521 : Fast.Chunk cfg 521 3 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=2) (by decide +kernel)
theorem rows524 : Fast.Chunk cfg 524 3 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 3 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
