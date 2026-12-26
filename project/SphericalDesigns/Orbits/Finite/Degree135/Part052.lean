import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 2 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=2) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
