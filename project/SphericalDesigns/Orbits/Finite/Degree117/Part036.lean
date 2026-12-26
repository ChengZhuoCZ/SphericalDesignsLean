import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 1 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 1 :=
  Fast.Band.valid (r:=1) (k:=102) (s:=2) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 1 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
