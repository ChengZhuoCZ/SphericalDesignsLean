import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows506 : Fast.Chunk cfg 506 2 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows510 : Fast.Chunk cfg 510 2 :=
  Fast.Band.valid (r:=5) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
