import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows161 : Fast.Chunk cfg 161 4 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows165 : Fast.Chunk cfg 165 4 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 4 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
