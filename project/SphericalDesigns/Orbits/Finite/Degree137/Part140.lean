import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows420 : Fast.Chunk cfg 420 1 :=
  Fast.Band.valid (r:=7) (k:=2) (s:=2) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 1 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=2) (by decide +kernel)
theorem rows422 : Fast.Chunk cfg 422 1 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
