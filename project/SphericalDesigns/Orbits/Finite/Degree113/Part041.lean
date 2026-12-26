import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows368 : Fast.Chunk cfg 368 3 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=2) (by decide +kernel)
theorem rows371 : Fast.Chunk cfg 371 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 3 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
