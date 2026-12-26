import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows506 : Fast.Chunk cfg 506 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 2 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows510 : Fast.Chunk cfg 510 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
