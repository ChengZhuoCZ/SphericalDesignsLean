import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows122 : Fast.Chunk cfg 122 3 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=2) (by decide +kernel)
theorem rows125 : Fast.Chunk cfg 125 3 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 3 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
