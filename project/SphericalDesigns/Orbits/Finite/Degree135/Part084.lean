import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows503 : Fast.Chunk cfg 503 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)
theorem rows505 : Fast.Chunk cfg 505 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=2) (by decide +kernel)
theorem rows507 : Fast.Chunk cfg 507 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
