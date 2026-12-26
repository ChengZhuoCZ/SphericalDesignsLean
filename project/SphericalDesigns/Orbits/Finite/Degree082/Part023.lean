import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows334 : Fast.Chunk cfg 334 5 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows339 : Fast.Chunk cfg 339 5 :=
  Fast.Band.valid (r:=5) (k:=5) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
