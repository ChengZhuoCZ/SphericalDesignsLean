import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 4 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows4 : Fast.Chunk cfg 4 4 :=
  Fast.Band.valid (r:=0) (k:=10) (s:=2) (by decide +kernel)
theorem rows8 : Fast.Chunk cfg 8 4 :=
  Fast.Band.valid (r:=0) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
