import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows219 : Fast.Chunk cfg 219 4 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 4 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 2 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
