import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 5 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows47 : Fast.Chunk cfg 47 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=2) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 5 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
