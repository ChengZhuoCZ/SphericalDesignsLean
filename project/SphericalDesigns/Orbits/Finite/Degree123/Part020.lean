import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows176 : Fast.Chunk cfg 176 3 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=2) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 3 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
