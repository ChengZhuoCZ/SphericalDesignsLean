import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows377 : Fast.Chunk cfg 377 5 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 5 :=
  Fast.Band.valid (r:=6) (k:=5) (s:=1) (by decide +kernel)
theorem rows387 : Fast.Chunk cfg 387 5 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
