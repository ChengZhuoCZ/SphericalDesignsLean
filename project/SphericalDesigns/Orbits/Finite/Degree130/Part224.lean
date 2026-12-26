import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows672 : Fast.Chunk cfg 672 1 :=
  Fast.Band.valid (r:=6) (k:=37) (s:=1) (by decide +kernel)
theorem rows673 : Fast.Chunk cfg 673 1 :=
  Fast.Band.valid (r:=6) (k:=38) (s:=1) (by decide +kernel)
theorem rows674 : Fast.Chunk cfg 674 1 :=
  Fast.Band.valid (r:=6) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
