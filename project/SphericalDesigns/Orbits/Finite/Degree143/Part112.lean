import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows671 : Fast.Chunk cfg 671 2 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)
theorem rows673 : Fast.Chunk cfg 673 2 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=2) (by decide +kernel)
theorem rows675 : Fast.Chunk cfg 675 2 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
