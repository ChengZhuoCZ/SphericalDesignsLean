import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows975 : Fast.Chunk cfg 975 1 :=
  Fast.Band.valid (r:=17) (k:=14) (s:=2) (by decide +kernel)
theorem rows976 : Fast.Chunk cfg 976 1 :=
  Fast.Band.valid (r:=17) (k:=16) (s:=2) (by decide +kernel)
theorem rows977 : Fast.Chunk cfg 977 1 :=
  Fast.Band.valid (r:=17) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
