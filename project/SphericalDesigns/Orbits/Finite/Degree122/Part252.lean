import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows756 : Fast.Chunk cfg 756 1 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=1) (by decide +kernel)
theorem rows757 : Fast.Chunk cfg 757 1 :=
  Fast.Band.valid (r:=7) (k:=65) (s:=1) (by decide +kernel)
theorem rows758 : Fast.Chunk cfg 758 1 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
