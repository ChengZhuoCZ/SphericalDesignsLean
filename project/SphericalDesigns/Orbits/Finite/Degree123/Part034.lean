import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 3 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 3 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=2) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 3 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
