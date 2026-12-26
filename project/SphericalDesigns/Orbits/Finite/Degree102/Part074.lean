import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows440 : Fast.Chunk cfg 440 2 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows442 : Fast.Chunk cfg 442 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)
theorem rows444 : Fast.Chunk cfg 444 2 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
