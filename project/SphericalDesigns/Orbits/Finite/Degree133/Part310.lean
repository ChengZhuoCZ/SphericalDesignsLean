import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows930 : Fast.Chunk cfg 930 1 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows931 : Fast.Chunk cfg 931 1 :=
  Fast.Band.valid (r:=19) (k:=2) (s:=2) (by decide +kernel)
theorem rows932 : Fast.Chunk cfg 932 1 :=
  Fast.Band.valid (r:=19) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
