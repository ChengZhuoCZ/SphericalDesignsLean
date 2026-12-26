import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows369 : Fast.Chunk cfg 369 1 :=
  Fast.Band.valid (r:=2) (k:=104) (s:=1) (by decide +kernel)
theorem rows370 : Fast.Chunk cfg 370 1 :=
  Fast.Band.valid (r:=2) (k:=105) (s:=1) (by decide +kernel)
theorem rows371 : Fast.Chunk cfg 371 1 :=
  Fast.Band.valid (r:=2) (k:=106) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
