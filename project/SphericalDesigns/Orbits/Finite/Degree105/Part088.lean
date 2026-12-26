import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows517 : Fast.Chunk cfg 517 2 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=2) (by decide +kernel)
theorem rows519 : Fast.Chunk cfg 519 2 :=
  Fast.Band.valid (r:=12) (k:=32) (s:=2) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 2 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
