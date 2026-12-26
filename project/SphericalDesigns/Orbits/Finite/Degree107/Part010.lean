import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows115 : Fast.Chunk cfg 115 4 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=2) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 4 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=2) (by decide +kernel)
theorem rows123 : Fast.Chunk cfg 123 4 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107
