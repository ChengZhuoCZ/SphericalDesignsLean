import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows846 : Fast.Chunk cfg 846 1 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)
theorem rows847 : Fast.Chunk cfg 847 1 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)
theorem rows848 : Fast.Chunk cfg 848 1 :=
  Fast.Band.valid (r:=8) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
