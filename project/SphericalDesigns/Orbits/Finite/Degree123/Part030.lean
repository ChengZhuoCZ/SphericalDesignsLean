import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows265 : Fast.Chunk cfg 265 3 :=
  Fast.Band.valid (r:=4) (k:=84) (s:=2) (by decide +kernel)
theorem rows268 : Fast.Chunk cfg 268 1 :=
  Fast.Band.valid (r:=4) (k:=90) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
