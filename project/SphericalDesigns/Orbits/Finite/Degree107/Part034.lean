import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows383 : Fast.Chunk cfg 383 4 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows387 : Fast.Chunk cfg 387 2 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=2) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 2 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
