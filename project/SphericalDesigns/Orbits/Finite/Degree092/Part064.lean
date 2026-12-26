import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows566 : Fast.Chunk cfg 566 3 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=1) (by decide +kernel)
theorem rows569 : Fast.Chunk cfg 569 3 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 3 :=
  Fast.Band.valid (r:=10) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
