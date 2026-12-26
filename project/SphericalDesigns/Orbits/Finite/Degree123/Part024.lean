import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows212 : Fast.Chunk cfg 212 3 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=2) (by decide +kernel)
theorem rows215 : Fast.Chunk cfg 215 3 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=2) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 3 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
