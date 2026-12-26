import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows373 : Fast.Chunk cfg 373 4 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows377 : Fast.Chunk cfg 377 4 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows381 : Fast.Chunk cfg 381 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
