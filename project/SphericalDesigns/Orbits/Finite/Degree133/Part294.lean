import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows882 : Fast.Chunk cfg 882 1 :=
  Fast.Band.valid (r:=17) (k:=32) (s:=2) (by decide +kernel)
theorem rows883 : Fast.Chunk cfg 883 1 :=
  Fast.Band.valid (r:=17) (k:=34) (s:=2) (by decide +kernel)
theorem rows884 : Fast.Chunk cfg 884 1 :=
  Fast.Band.valid (r:=17) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
