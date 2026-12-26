import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows756 : Fast.Chunk cfg 756 1 :=
  Fast.Band.valid (r:=12) (k:=74) (s:=2) (by decide +kernel)
theorem rows757 : Fast.Chunk cfg 757 1 :=
  Fast.Band.valid (r:=12) (k:=76) (s:=2) (by decide +kernel)
theorem rows758 : Fast.Chunk cfg 758 1 :=
  Fast.Band.valid (r:=12) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
