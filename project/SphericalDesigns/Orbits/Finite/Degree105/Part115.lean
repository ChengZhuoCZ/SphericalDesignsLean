import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows672 : Fast.Chunk cfg 672 2 :=
  Fast.Band.valid (r:=19) (k:=16) (s:=2) (by decide +kernel)
theorem rows674 : Fast.Chunk cfg 674 2 :=
  Fast.Band.valid (r:=19) (k:=20) (s:=2) (by decide +kernel)
theorem rows676 : Fast.Chunk cfg 676 2 :=
  Fast.Band.valid (r:=19) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
