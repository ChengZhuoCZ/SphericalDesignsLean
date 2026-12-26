import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows312 : Fast.Chunk cfg 312 2 :=
  Fast.Band.valid (r:=8) (k:=50) (s:=2) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 5 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 5 :=
  Fast.Band.valid (r:=9) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
