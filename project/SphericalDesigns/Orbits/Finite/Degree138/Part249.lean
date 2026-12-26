import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows747 : Fast.Chunk cfg 747 1 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=1) (by decide +kernel)
theorem rows748 : Fast.Chunk cfg 748 1 :=
  Fast.Band.valid (r:=6) (k:=65) (s:=1) (by decide +kernel)
theorem rows749 : Fast.Chunk cfg 749 1 :=
  Fast.Band.valid (r:=6) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
