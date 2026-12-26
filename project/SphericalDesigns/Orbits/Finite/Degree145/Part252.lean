import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows756 : Fast.Chunk cfg 756 1 :=
  Fast.Band.valid (r:=12) (k:=26) (s:=2) (by decide +kernel)
theorem rows757 : Fast.Chunk cfg 757 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=2) (by decide +kernel)
theorem rows758 : Fast.Chunk cfg 758 1 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
