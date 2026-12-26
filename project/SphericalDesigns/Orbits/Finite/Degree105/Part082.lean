import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows482 : Fast.Chunk cfg 482 2 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=2) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 2 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)
theorem rows486 : Fast.Chunk cfg 486 2 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
