import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows849 : Fast.Chunk cfg 849 1 :=
  Fast.Band.valid (r:=22) (k:=28) (s:=2) (by decide +kernel)
theorem rows850 : Fast.Chunk cfg 850 1 :=
  Fast.Band.valid (r:=23) (k:=0) (s:=2) (by decide +kernel)
theorem rows851 : Fast.Chunk cfg 851 1 :=
  Fast.Band.valid (r:=23) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
