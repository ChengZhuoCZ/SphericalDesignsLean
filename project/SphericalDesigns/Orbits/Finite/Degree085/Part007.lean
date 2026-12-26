import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows98 : Fast.Chunk cfg 98 5 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 5 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)
theorem rows108 : Fast.Chunk cfg 108 5 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
