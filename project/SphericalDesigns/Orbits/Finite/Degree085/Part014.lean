import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows199 : Fast.Chunk cfg 199 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=2) (by decide +kernel)
theorem rows204 : Fast.Chunk cfg 204 5 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 5 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
