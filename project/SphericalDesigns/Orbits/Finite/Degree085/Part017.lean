import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows242 : Fast.Chunk cfg 242 5 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 5 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows252 : Fast.Chunk cfg 252 5 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
