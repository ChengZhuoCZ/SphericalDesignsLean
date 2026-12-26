import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows930 : Fast.Chunk cfg 930 1 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=1) (by decide +kernel)
theorem rows931 : Fast.Chunk cfg 931 1 :=
  Fast.Band.valid (r:=11) (k:=19) (s:=1) (by decide +kernel)
theorem rows932 : Fast.Chunk cfg 932 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
