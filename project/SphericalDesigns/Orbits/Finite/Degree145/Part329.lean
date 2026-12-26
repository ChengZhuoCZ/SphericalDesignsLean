import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows987 : Fast.Chunk cfg 987 1 :=
  Fast.Band.valid (r:=17) (k:=38) (s:=2) (by decide +kernel)
theorem rows988 : Fast.Chunk cfg 988 1 :=
  Fast.Band.valid (r:=17) (k:=40) (s:=2) (by decide +kernel)
theorem rows989 : Fast.Chunk cfg 989 1 :=
  Fast.Band.valid (r:=17) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
