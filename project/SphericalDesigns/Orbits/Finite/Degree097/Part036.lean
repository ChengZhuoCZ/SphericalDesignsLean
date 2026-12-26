import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows318 : Fast.Chunk cfg 318 3 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=2) (by decide +kernel)
theorem rows321 : Fast.Chunk cfg 321 3 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows324 : Fast.Chunk cfg 324 3 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
