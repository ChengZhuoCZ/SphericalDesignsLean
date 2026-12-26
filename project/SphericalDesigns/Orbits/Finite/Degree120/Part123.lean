import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows730 : Fast.Chunk cfg 730 2 :=
  Fast.Band.valid (r:=9) (k:=2) (s:=1) (by decide +kernel)
theorem rows732 : Fast.Chunk cfg 732 2 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=1) (by decide +kernel)
theorem rows734 : Fast.Chunk cfg 734 2 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
