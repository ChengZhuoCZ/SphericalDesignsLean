import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows449 : Fast.Chunk cfg 449 5 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 4 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)
theorem rows458 : Fast.Chunk cfg 458 5 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
