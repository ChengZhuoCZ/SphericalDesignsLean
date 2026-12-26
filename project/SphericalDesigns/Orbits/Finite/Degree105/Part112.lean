import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows655 : Fast.Chunk cfg 655 2 :=
  Fast.Band.valid (r:=18) (k:=16) (s:=2) (by decide +kernel)
theorem rows657 : Fast.Chunk cfg 657 2 :=
  Fast.Band.valid (r:=18) (k:=20) (s:=2) (by decide +kernel)
theorem rows659 : Fast.Chunk cfg 659 2 :=
  Fast.Band.valid (r:=18) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
