import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows993 : Fast.Chunk cfg 993 1 :=
  Fast.Band.valid (r:=17) (k:=50) (s:=2) (by decide +kernel)
theorem rows994 : Fast.Chunk cfg 994 1 :=
  Fast.Band.valid (r:=17) (k:=52) (s:=2) (by decide +kernel)
theorem rows995 : Fast.Chunk cfg 995 1 :=
  Fast.Band.valid (r:=17) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
