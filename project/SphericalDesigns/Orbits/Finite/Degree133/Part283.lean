import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows849 : Fast.Chunk cfg 849 1 :=
  Fast.Band.valid (r:=16) (k:=36) (s:=2) (by decide +kernel)
theorem rows850 : Fast.Chunk cfg 850 1 :=
  Fast.Band.valid (r:=16) (k:=38) (s:=2) (by decide +kernel)
theorem rows851 : Fast.Chunk cfg 851 1 :=
  Fast.Band.valid (r:=16) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
