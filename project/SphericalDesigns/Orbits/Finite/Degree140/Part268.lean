import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows804 : Fast.Chunk cfg 804 1 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=1) (by decide +kernel)
theorem rows805 : Fast.Chunk cfg 805 1 :=
  Fast.Band.valid (r:=7) (k:=29) (s:=1) (by decide +kernel)
theorem rows806 : Fast.Chunk cfg 806 1 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
