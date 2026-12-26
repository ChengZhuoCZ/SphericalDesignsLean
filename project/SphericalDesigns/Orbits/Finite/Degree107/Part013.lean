import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows149 : Fast.Chunk cfg 149 4 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows153 : Fast.Chunk cfg 153 4 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=2) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 4 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
