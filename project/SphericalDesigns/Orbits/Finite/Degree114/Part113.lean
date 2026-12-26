import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows672 : Fast.Chunk cfg 672 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)
theorem rows674 : Fast.Chunk cfg 674 2 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=1) (by decide +kernel)
theorem rows676 : Fast.Chunk cfg 676 2 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
