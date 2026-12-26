import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows476 : Fast.Chunk cfg 476 3 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=2) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 3 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)
theorem rows482 : Fast.Chunk cfg 482 3 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
