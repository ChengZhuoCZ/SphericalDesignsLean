import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows323 : Fast.Chunk cfg 323 2 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=1) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 2 :=
  Fast.Band.valid (r:=2) (k:=94) (s:=1) (by decide +kernel)
theorem rows327 : Fast.Chunk cfg 327 2 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
