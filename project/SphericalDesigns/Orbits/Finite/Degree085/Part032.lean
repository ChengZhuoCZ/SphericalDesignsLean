import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows447 : Fast.Chunk cfg 447 5 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 5 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=2) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 1 :=
  Fast.Band.valid (r:=16) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
