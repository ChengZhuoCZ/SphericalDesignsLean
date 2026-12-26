import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows594 : Fast.Chunk cfg 594 3 :=
  Fast.Band.valid (r:=19) (k:=12) (s:=2) (by decide +kernel)
theorem rows597 : Fast.Chunk cfg 597 2 :=
  Fast.Band.valid (r:=19) (k:=18) (s:=2) (by decide +kernel)
theorem rows599 : Fast.Chunk cfg 599 3 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
