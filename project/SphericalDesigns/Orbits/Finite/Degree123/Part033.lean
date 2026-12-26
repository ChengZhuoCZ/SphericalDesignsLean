import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows290 : Fast.Chunk cfg 290 3 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=2) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 3 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 3 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
