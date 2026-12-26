import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows375 : Fast.Chunk cfg 375 1 :=
  Fast.Band.valid (r:=2) (k:=114) (s:=1) (by decide +kernel)
theorem rows376 : Fast.Chunk cfg 376 1 :=
  Fast.Band.valid (r:=2) (k:=115) (s:=1) (by decide +kernel)
theorem rows377 : Fast.Chunk cfg 377 1 :=
  Fast.Band.valid (r:=2) (k:=116) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
