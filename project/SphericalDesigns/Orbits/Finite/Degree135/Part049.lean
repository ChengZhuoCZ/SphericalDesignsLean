import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows293 : Fast.Chunk cfg 293 2 :=
  Fast.Band.valid (r:=4) (k:=92) (s:=2) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 2 :=
  Fast.Band.valid (r:=4) (k:=96) (s:=2) (by decide +kernel)
theorem rows297 : Fast.Chunk cfg 297 2 :=
  Fast.Band.valid (r:=4) (k:=100) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
