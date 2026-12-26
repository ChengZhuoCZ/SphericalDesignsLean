import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows747 : Fast.Chunk cfg 747 1 :=
  Fast.Band.valid (r:=7) (k:=41) (s:=1) (by decide +kernel)
theorem rows748 : Fast.Chunk cfg 748 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=1) (by decide +kernel)
theorem rows749 : Fast.Chunk cfg 749 1 :=
  Fast.Band.valid (r:=7) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
