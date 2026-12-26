import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows330 : Fast.Chunk cfg 330 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=2) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
