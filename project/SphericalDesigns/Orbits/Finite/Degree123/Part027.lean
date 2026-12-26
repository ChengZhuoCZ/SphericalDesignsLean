import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows238 : Fast.Chunk cfg 238 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 3 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 3 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
