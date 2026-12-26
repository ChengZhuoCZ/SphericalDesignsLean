import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows338 : Fast.Chunk cfg 338 3 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=1) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 2 :=
  Fast.Band.valid (r:=3) (k:=69) (s:=1) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
