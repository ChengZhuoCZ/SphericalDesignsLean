import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows326 : Fast.Chunk cfg 326 3 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 3 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
