import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows309 : Fast.Chunk cfg 309 4 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=2) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 4 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
