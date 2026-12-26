import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows422 : Fast.Chunk cfg 422 3 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 3 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=2) (by decide +kernel)
theorem rows428 : Fast.Chunk cfg 428 3 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
