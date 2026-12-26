import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows106 : Fast.Chunk cfg 106 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 3 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
