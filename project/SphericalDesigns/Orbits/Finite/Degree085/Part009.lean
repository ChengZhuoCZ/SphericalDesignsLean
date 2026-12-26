import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows127 : Fast.Chunk cfg 127 5 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=2) (by decide +kernel)
theorem rows132 : Fast.Chunk cfg 132 5 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 5 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
