import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 4 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 4 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 4 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
