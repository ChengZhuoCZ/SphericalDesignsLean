import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows284 : Fast.Chunk cfg 284 3 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=2) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 3 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=2) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 3 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
