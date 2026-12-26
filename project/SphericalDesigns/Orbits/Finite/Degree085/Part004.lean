import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows57 : Fast.Chunk cfg 57 5 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)
theorem rows62 : Fast.Chunk cfg 62 5 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 5 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
