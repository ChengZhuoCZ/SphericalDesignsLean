import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows597 : Fast.Chunk cfg 597 1 :=
  Fast.Band.valid (r:=4) (k:=98) (s:=1) (by decide +kernel)
theorem rows598 : Fast.Chunk cfg 598 1 :=
  Fast.Band.valid (r:=4) (k:=99) (s:=1) (by decide +kernel)
theorem rows599 : Fast.Chunk cfg 599 1 :=
  Fast.Band.valid (r:=4) (k:=100) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
