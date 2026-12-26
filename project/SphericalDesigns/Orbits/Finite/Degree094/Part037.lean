import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows329 : Fast.Chunk cfg 329 2 :=
  Fast.Band.valid (r:=3) (k:=69) (s:=1) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 3 :=
  Fast.Band.valid (r:=4) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
