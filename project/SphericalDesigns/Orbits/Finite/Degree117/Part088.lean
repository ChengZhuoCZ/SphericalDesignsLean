import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows264 : Fast.Chunk cfg 264 1 :=
  Fast.Band.valid (r:=4) (k:=82) (s:=2) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 1 :=
  Fast.Band.valid (r:=4) (k:=84) (s:=2) (by decide +kernel)
theorem rows266 : Fast.Chunk cfg 266 1 :=
  Fast.Band.valid (r:=4) (k:=86) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
