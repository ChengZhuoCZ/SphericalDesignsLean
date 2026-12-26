import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows532 : Fast.Chunk cfg 532 3 :=
  Fast.Band.valid (r:=17) (k:=12) (s:=2) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 3 :=
  Fast.Band.valid (r:=17) (k:=18) (s:=2) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 1 :=
  Fast.Band.valid (r:=17) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
