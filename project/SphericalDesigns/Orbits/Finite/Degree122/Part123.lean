import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows369 : Fast.Chunk cfg 369 1 :=
  Fast.Band.valid (r:=3) (k:=25) (s:=1) (by decide +kernel)
theorem rows370 : Fast.Chunk cfg 370 1 :=
  Fast.Band.valid (r:=3) (k:=26) (s:=1) (by decide +kernel)
theorem rows371 : Fast.Chunk cfg 371 1 :=
  Fast.Band.valid (r:=3) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
