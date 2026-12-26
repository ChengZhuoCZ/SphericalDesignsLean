import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows81 : Fast.Chunk cfg 81 4 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 4 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=2) (by decide +kernel)
theorem rows89 : Fast.Chunk cfg 89 4 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
