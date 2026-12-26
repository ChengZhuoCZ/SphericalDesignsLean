import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows517 : Fast.Chunk cfg 517 2 :=
  Fast.Band.valid (r:=6) (k:=2) (s:=1) (by decide +kernel)
theorem rows519 : Fast.Chunk cfg 519 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=1) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 2 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
