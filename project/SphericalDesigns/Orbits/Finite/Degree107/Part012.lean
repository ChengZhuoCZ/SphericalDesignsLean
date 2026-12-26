import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows139 : Fast.Chunk cfg 139 4 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)
theorem rows143 : Fast.Chunk cfg 143 4 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)
theorem rows147 : Fast.Chunk cfg 147 2 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
