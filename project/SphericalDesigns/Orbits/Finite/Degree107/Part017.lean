import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows195 : Fast.Chunk cfg 195 4 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 4 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows203 : Fast.Chunk cfg 203 4 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
