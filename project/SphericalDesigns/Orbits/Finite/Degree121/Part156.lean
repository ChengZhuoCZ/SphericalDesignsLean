import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows468 : Fast.Chunk cfg 468 1 :=
  Fast.Band.valid (r:=8) (k:=74) (s:=2) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 1 :=
  Fast.Band.valid (r:=8) (k:=76) (s:=2) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 1 :=
  Fast.Band.valid (r:=8) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
