import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows253 : Fast.Chunk cfg 253 4 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 4 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows261 : Fast.Chunk cfg 261 2 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
