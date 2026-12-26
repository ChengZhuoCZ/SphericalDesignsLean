import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows48 : Fast.Chunk cfg 48 4 :=
  Fast.Band.valid (r:=0) (k:=98) (s:=2) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 1 :=
  Fast.Band.valid (r:=0) (k:=106) (s:=2) (by decide +kernel)
theorem rows53 : Fast.Chunk cfg 53 4 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
