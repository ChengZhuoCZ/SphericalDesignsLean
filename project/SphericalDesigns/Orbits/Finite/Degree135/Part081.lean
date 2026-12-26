import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows485 : Fast.Chunk cfg 485 2 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 2 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)
theorem rows489 : Fast.Chunk cfg 489 2 :=
  Fast.Band.valid (r:=9) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
