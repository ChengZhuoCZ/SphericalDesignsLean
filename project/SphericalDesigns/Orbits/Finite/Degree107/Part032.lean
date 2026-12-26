import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows363 : Fast.Chunk cfg 363 4 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 4 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)
theorem rows371 : Fast.Chunk cfg 371 2 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
