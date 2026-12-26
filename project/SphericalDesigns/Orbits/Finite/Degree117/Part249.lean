import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows747 : Fast.Chunk cfg 747 1 :=
  Fast.Band.valid (r:=17) (k:=34) (s:=2) (by decide +kernel)
theorem rows748 : Fast.Chunk cfg 748 1 :=
  Fast.Band.valid (r:=17) (k:=36) (s:=2) (by decide +kernel)
theorem rows749 : Fast.Chunk cfg 749 1 :=
  Fast.Band.valid (r:=17) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
