import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows804 : Fast.Chunk cfg 804 1 :=
  Fast.Band.valid (r:=18) (k:=26) (s:=2) (by decide +kernel)
theorem rows805 : Fast.Chunk cfg 805 1 :=
  Fast.Band.valid (r:=18) (k:=28) (s:=2) (by decide +kernel)
theorem rows806 : Fast.Chunk cfg 806 1 :=
  Fast.Band.valid (r:=18) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
