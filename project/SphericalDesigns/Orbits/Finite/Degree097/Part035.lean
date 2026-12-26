import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows309 : Fast.Chunk cfg 309 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=2) (by decide +kernel)
theorem rows312 : Fast.Chunk cfg 312 3 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 3 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
