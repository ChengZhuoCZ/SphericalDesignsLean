import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows846 : Fast.Chunk cfg 846 1 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=1) (by decide +kernel)
theorem rows847 : Fast.Chunk cfg 847 1 :=
  Fast.Band.valid (r:=9) (k:=29) (s:=1) (by decide +kernel)
theorem rows848 : Fast.Chunk cfg 848 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
