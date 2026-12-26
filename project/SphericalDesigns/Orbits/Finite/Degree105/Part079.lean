import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 2 :=
  Fast.Band.valid (r:=10) (k:=52) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 2 :=
  Fast.Band.valid (r:=10) (k:=56) (s:=2) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 2 :=
  Fast.Band.valid (r:=10) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
