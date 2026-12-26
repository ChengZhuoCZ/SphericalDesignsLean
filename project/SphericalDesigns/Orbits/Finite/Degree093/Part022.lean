import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows193 : Fast.Chunk cfg 193 3 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 3 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 3 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
