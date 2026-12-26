import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows63 : Fast.Chunk cfg 63 3 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)
theorem rows66 : Fast.Chunk cfg 66 3 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows69 : Fast.Chunk cfg 69 3 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
