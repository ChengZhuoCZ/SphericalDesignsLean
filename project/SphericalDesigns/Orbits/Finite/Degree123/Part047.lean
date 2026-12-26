import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows413 : Fast.Chunk cfg 413 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows416 : Fast.Chunk cfg 416 3 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=2) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 3 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
