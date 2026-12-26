import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows597 : Fast.Chunk cfg 597 1 :=
  Fast.Band.valid (r:=9) (k:=62) (s:=2) (by decide +kernel)
theorem rows598 : Fast.Chunk cfg 598 1 :=
  Fast.Band.valid (r:=9) (k:=64) (s:=2) (by decide +kernel)
theorem rows599 : Fast.Chunk cfg 599 1 :=
  Fast.Band.valid (r:=9) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
