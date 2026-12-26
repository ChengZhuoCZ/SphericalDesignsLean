import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows564 : Fast.Chunk cfg 564 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 2 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=1) (by decide +kernel)
theorem rows568 : Fast.Chunk cfg 568 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
