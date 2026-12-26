import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows452 : Fast.Chunk cfg 452 2 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=1) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 2 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=1) (by decide +kernel)
theorem rows456 : Fast.Chunk cfg 456 2 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
