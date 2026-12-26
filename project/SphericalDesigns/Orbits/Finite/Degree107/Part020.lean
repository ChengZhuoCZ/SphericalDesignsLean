import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows229 : Fast.Chunk cfg 229 4 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 4 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 4 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
