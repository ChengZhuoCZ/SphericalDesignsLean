import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows263 : Fast.Chunk cfg 263 4 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows267 : Fast.Chunk cfg 267 4 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 4 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
