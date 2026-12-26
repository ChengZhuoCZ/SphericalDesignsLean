import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows422 : Fast.Chunk cfg 422 3 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=2) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 3 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows428 : Fast.Chunk cfg 428 3 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
