import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows57 : Fast.Chunk cfg 57 4 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=2) (by decide +kernel)
theorem rows61 : Fast.Chunk cfg 61 4 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 4 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
