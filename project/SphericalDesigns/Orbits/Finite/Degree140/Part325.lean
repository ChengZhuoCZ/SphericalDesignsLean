import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows975 : Fast.Chunk cfg 975 1 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)
theorem rows976 : Fast.Chunk cfg 976 1 :=
  Fast.Band.valid (r:=10) (k:=17) (s:=1) (by decide +kernel)
theorem rows977 : Fast.Chunk cfg 977 1 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
