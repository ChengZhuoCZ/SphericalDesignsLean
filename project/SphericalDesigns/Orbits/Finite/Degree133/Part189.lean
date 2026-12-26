import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows567 : Fast.Chunk cfg 567 1 :=
  Fast.Band.valid (r:=9) (k:=74) (s:=2) (by decide +kernel)
theorem rows568 : Fast.Chunk cfg 568 1 :=
  Fast.Band.valid (r:=9) (k:=76) (s:=2) (by decide +kernel)
theorem rows569 : Fast.Chunk cfg 569 1 :=
  Fast.Band.valid (r:=9) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
