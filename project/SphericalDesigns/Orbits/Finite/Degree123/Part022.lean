import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows194 : Fast.Chunk cfg 194 3 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=2) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 3 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows200 : Fast.Chunk cfg 200 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
