import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows297 : Fast.Chunk cfg 297 4 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 4 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=2) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 4 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
