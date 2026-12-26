import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows30 : Fast.Chunk cfg 30 5 :=
  Fast.Band.valid (r:=0) (k:=62) (s:=2) (by decide +kernel)
theorem rows35 : Fast.Chunk cfg 35 5 :=
  Fast.Band.valid (r:=0) (k:=72) (s:=2) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 2 :=
  Fast.Band.valid (r:=0) (k:=82) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
