import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows227 : Fast.Chunk cfg 227 5 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 5 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=2) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 5 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
