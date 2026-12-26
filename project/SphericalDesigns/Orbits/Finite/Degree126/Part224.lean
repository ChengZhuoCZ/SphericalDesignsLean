import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows672 : Fast.Chunk cfg 672 1 :=
  Fast.Band.valid (r:=6) (k:=31) (s:=1) (by decide +kernel)
theorem rows673 : Fast.Chunk cfg 673 1 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=1) (by decide +kernel)
theorem rows674 : Fast.Chunk cfg 674 1 :=
  Fast.Band.valid (r:=6) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
