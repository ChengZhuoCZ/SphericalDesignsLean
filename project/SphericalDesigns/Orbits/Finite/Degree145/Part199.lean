import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows597 : Fast.Chunk cfg 597 1 :=
  Fast.Band.valid (r:=9) (k:=26) (s:=2) (by decide +kernel)
theorem rows598 : Fast.Chunk cfg 598 1 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=2) (by decide +kernel)
theorem rows599 : Fast.Chunk cfg 599 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
