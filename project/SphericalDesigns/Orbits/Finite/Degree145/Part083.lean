import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows249 : Fast.Chunk cfg 249 1 :=
  Fast.Band.valid (r:=3) (k:=74) (s:=2) (by decide +kernel)
theorem rows250 : Fast.Chunk cfg 250 1 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=2) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 1 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
