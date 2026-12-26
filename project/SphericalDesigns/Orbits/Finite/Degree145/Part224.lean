import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows672 : Fast.Chunk cfg 672 1 :=
  Fast.Band.valid (r:=10) (k:=66) (s:=2) (by decide +kernel)
theorem rows673 : Fast.Chunk cfg 673 1 :=
  Fast.Band.valid (r:=10) (k:=68) (s:=2) (by decide +kernel)
theorem rows674 : Fast.Chunk cfg 674 1 :=
  Fast.Band.valid (r:=10) (k:=70) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
