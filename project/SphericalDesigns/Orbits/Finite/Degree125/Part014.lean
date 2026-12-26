import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=2) (by decide +kernel)
theorem rows86 : Fast.Chunk cfg 86 2 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 2 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
