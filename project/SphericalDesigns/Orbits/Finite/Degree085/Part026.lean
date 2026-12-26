import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows367 : Fast.Chunk cfg 367 5 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=2) (by decide +kernel)
theorem rows372 : Fast.Chunk cfg 372 5 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=2) (by decide +kernel)
theorem rows377 : Fast.Chunk cfg 377 5 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
