import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows446 : Fast.Chunk cfg 446 3 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 3 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=2) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 2 :=
  Fast.Band.valid (r:=12) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
