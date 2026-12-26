import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows147 : Fast.Chunk cfg 147 1 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=2) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 1 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
