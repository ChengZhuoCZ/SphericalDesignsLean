import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows422 : Fast.Chunk cfg 422 2 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 3 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 3 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
