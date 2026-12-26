import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows323 : Fast.Chunk cfg 323 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=2) (by decide +kernel)
theorem rows327 : Fast.Chunk cfg 327 2 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
