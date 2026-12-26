import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows659 : Fast.Chunk cfg 659 2 :=
  Fast.Band.valid (r:=16) (k:=24) (s:=2) (by decide +kernel)
theorem rows661 : Fast.Chunk cfg 661 1 :=
  Fast.Band.valid (r:=16) (k:=28) (s:=2) (by decide +kernel)
theorem rows662 : Fast.Chunk cfg 662 2 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
