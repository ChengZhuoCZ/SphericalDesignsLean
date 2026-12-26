import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows434 : Fast.Chunk cfg 434 5 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 5 :=
  Fast.Band.valid (r:=15) (k:=10) (s:=2) (by decide +kernel)
theorem rows444 : Fast.Chunk cfg 444 3 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
