import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows438 : Fast.Chunk cfg 438 1 :=
  Fast.Band.valid (r:=6) (k:=62) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 1 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=2) (by decide +kernel)
theorem rows440 : Fast.Chunk cfg 440 1 :=
  Fast.Band.valid (r:=6) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
