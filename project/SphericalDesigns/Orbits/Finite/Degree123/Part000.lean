import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 3 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows3 : Fast.Chunk cfg 3 3 :=
  Fast.Band.valid (r:=0) (k:=8) (s:=2) (by decide +kernel)
theorem rows6 : Fast.Chunk cfg 6 3 :=
  Fast.Band.valid (r:=0) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
