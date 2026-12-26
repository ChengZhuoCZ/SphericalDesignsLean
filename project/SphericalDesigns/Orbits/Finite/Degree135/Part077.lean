import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows461 : Fast.Chunk cfg 461 2 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 2 :=
  Fast.Band.valid (r:=8) (k:=64) (s:=2) (by decide +kernel)
theorem rows465 : Fast.Chunk cfg 465 2 :=
  Fast.Band.valid (r:=8) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
