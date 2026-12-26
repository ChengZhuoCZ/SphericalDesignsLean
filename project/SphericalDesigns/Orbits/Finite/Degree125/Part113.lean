import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows670 : Fast.Chunk cfg 670 2 :=
  Fast.Band.valid (r:=17) (k:=16) (s:=2) (by decide +kernel)
theorem rows672 : Fast.Chunk cfg 672 2 :=
  Fast.Band.valid (r:=17) (k:=20) (s:=2) (by decide +kernel)
theorem rows674 : Fast.Chunk cfg 674 2 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
