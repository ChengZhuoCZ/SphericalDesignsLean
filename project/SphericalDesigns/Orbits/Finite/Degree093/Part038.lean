import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows334 : Fast.Chunk cfg 334 3 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 3 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 3 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
