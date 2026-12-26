import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows394 : Fast.Chunk cfg 394 3 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=2) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 3 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=2) (by decide +kernel)
theorem rows400 : Fast.Chunk cfg 400 3 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
