import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows624 : Fast.Chunk cfg 624 1 :=
  Fast.Band.valid (r:=10) (k:=90) (s:=2) (by decide +kernel)
theorem rows625 : Fast.Chunk cfg 625 1 :=
  Fast.Band.valid (r:=10) (k:=92) (s:=2) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
