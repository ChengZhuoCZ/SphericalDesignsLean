import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows480 : Fast.Chunk cfg 480 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=2) (by decide +kernel)
theorem rows482 : Fast.Chunk cfg 482 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 2 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
