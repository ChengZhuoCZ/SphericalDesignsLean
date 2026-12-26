import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows849 : Fast.Chunk cfg 849 1 :=
  Fast.Band.valid (r:=8) (k:=2) (s:=1) (by decide +kernel)
theorem rows850 : Fast.Chunk cfg 850 1 :=
  Fast.Band.valid (r:=8) (k:=3) (s:=1) (by decide +kernel)
theorem rows851 : Fast.Chunk cfg 851 1 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
