import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows241 : Fast.Chunk cfg 241 4 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 4 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 4 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
