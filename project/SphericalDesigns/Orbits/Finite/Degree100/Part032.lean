import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows284 : Fast.Chunk cfg 284 3 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 3 :=
  Fast.Band.valid (r:=3) (k:=15) (s:=1) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
