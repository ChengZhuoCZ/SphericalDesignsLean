import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows386 : Fast.Chunk cfg 386 3 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 3 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)
theorem rows392 : Fast.Chunk cfg 392 3 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
