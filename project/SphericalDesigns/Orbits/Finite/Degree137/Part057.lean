import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows171 : Fast.Chunk cfg 171 1 :=
  Fast.Band.valid (r:=2) (k:=74) (s:=2) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 1 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=2) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 1 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
