import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows848 : Fast.Chunk cfg 848 2 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=1) (by decide +kernel)
theorem rows850 : Fast.Chunk cfg 850 1 :=
  Fast.Band.valid (r:=11) (k:=26) (s:=1) (by decide +kernel)
theorem rows851 : Fast.Chunk cfg 851 2 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
