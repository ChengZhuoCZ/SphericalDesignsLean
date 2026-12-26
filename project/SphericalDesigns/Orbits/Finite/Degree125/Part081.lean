import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows482 : Fast.Chunk cfg 482 2 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 2 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=2) (by decide +kernel)
theorem rows486 : Fast.Chunk cfg 486 2 :=
  Fast.Band.valid (r:=9) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
