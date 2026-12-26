import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 1 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=2) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 1 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=2) (by decide +kernel)
theorem rows86 : Fast.Chunk cfg 86 1 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
