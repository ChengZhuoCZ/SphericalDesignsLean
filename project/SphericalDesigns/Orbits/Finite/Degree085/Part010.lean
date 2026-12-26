import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows142 : Fast.Chunk cfg 142 5 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows147 : Fast.Chunk cfg 147 5 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=2) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 5 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
