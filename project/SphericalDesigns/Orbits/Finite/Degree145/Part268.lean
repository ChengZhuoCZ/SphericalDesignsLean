import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows804 : Fast.Chunk cfg 804 1 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)
theorem rows805 : Fast.Chunk cfg 805 1 :=
  Fast.Band.valid (r:=13) (k:=26) (s:=2) (by decide +kernel)
theorem rows806 : Fast.Chunk cfg 806 1 :=
  Fast.Band.valid (r:=13) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
