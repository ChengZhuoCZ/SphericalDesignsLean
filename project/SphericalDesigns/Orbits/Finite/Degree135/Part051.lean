import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows305 : Fast.Chunk cfg 305 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows309 : Fast.Chunk cfg 309 2 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
