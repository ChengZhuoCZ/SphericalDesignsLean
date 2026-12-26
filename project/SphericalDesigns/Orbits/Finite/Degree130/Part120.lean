import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows360 : Fast.Chunk cfg 360 1 :=
  Fast.Band.valid (r:=2) (k:=109) (s:=1) (by decide +kernel)
theorem rows361 : Fast.Chunk cfg 361 1 :=
  Fast.Band.valid (r:=2) (k:=110) (s:=1) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 1 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
