import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows422 : Fast.Chunk cfg 422 5 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=1) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 5 :=
  Fast.Band.valid (r:=7) (k:=15) (s:=1) (by decide +kernel)
theorem rows432 : Fast.Chunk cfg 432 5 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
