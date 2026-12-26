import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows355 : Fast.Chunk cfg 355 3 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=1) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 3 :=
  Fast.Band.valid (r:=4) (k:=27) (s:=1) (by decide +kernel)
theorem rows361 : Fast.Chunk cfg 361 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
