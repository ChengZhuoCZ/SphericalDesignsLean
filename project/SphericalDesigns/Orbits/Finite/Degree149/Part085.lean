import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows506 : Fast.Chunk cfg 506 2 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 2 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=2) (by decide +kernel)
theorem rows510 : Fast.Chunk cfg 510 2 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
