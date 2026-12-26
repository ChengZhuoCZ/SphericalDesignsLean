import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 2 :=
  Fast.Band.valid (r:=0) (k:=109) (s:=1) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 2 :=
  Fast.Band.valid (r:=0) (k:=111) (s:=1) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 2 :=
  Fast.Band.valid (r:=0) (k:=113) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
