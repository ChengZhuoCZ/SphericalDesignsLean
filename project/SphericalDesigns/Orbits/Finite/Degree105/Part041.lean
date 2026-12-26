import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows243 : Fast.Chunk cfg 243 1 :=
  Fast.Band.valid (r:=4) (k:=88) (s:=2) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows246 : Fast.Chunk cfg 246 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
