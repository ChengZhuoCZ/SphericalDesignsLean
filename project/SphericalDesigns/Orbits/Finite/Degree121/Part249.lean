import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows747 : Fast.Chunk cfg 747 1 :=
  Fast.Band.valid (r:=16) (k:=24) (s:=2) (by decide +kernel)
theorem rows748 : Fast.Chunk cfg 748 1 :=
  Fast.Band.valid (r:=16) (k:=26) (s:=2) (by decide +kernel)
theorem rows749 : Fast.Chunk cfg 749 1 :=
  Fast.Band.valid (r:=16) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
