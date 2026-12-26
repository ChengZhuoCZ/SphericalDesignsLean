import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows585 : Fast.Chunk cfg 585 1 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=1) (by decide +kernel)
theorem rows586 : Fast.Chunk cfg 586 1 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)
theorem rows587 : Fast.Chunk cfg 587 1 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
