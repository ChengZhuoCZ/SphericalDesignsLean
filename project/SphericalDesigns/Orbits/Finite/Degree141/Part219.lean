import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows657 : Fast.Chunk cfg 657 1 :=
  Fast.Band.valid (r:=10) (k:=76) (s:=2) (by decide +kernel)
theorem rows658 : Fast.Chunk cfg 658 1 :=
  Fast.Band.valid (r:=10) (k:=78) (s:=2) (by decide +kernel)
theorem rows659 : Fast.Chunk cfg 659 1 :=
  Fast.Band.valid (r:=10) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
