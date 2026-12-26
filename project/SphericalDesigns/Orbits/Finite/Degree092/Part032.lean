import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows284 : Fast.Chunk cfg 284 3 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 3 :=
  Fast.Band.valid (r:=3) (k:=33) (s:=1) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
