import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows849 : Fast.Chunk cfg 849 1 :=
  Fast.Band.valid (r:=14) (k:=76) (s:=2) (by decide +kernel)
theorem rows850 : Fast.Chunk cfg 850 1 :=
  Fast.Band.valid (r:=14) (k:=78) (s:=2) (by decide +kernel)
theorem rows851 : Fast.Chunk cfg 851 1 :=
  Fast.Band.valid (r:=14) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
