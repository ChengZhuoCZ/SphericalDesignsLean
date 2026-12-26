import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 2 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 2 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=2) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
