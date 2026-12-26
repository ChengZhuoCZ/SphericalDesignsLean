import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows207 : Fast.Chunk cfg 207 4 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=2) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 4 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows215 : Fast.Chunk cfg 215 4 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
