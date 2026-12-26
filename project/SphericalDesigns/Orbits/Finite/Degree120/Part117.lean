import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows695 : Fast.Chunk cfg 695 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)
theorem rows697 : Fast.Chunk cfg 697 2 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)
theorem rows699 : Fast.Chunk cfg 699 2 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
