import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows695 : Fast.Chunk cfg 695 2 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=1) (by decide +kernel)
theorem rows697 : Fast.Chunk cfg 697 2 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=1) (by decide +kernel)
theorem rows699 : Fast.Chunk cfg 699 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
