import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows849 : Fast.Chunk cfg 849 1 :=
  Fast.Band.valid (r:=8) (k:=58) (s:=1) (by decide +kernel)
theorem rows850 : Fast.Chunk cfg 850 1 :=
  Fast.Band.valid (r:=8) (k:=59) (s:=1) (by decide +kernel)
theorem rows851 : Fast.Chunk cfg 851 1 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
