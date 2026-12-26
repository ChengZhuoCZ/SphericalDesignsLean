import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows198 : Fast.Chunk cfg 198 2 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=1) (by decide +kernel)
theorem rows200 : Fast.Chunk cfg 200 2 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=1) (by decide +kernel)
theorem rows202 : Fast.Chunk cfg 202 2 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
