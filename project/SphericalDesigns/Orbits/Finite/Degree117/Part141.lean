import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 1 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 1 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 1 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
