import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows83 : Fast.Chunk cfg 83 5 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 5 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=2) (by decide +kernel)
theorem rows93 : Fast.Chunk cfg 93 5 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
