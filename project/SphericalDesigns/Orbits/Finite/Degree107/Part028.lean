import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows319 : Fast.Chunk cfg 319 4 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 4 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=2) (by decide +kernel)
theorem rows327 : Fast.Chunk cfg 327 4 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
