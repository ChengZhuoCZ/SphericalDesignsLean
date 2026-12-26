import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows420 : Fast.Chunk cfg 420 4 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 5 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows429 : Fast.Chunk cfg 429 2 :=
  Fast.Band.valid (r:=17) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
