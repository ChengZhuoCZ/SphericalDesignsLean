import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 3 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=2) (by decide +kernel)
theorem rows242 : Fast.Chunk cfg 242 3 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 3 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
