import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 1 :=
  Fast.Band.valid (r:=3) (k:=104) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 1 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 1 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
