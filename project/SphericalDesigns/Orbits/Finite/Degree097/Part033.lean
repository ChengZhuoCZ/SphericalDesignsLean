import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows293 : Fast.Chunk cfg 293 3 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 3 :=
  Fast.Band.valid (r:=6) (k:=66) (s:=2) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
