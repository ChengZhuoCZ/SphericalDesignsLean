import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows566 : Fast.Chunk cfg 566 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)
theorem rows569 : Fast.Chunk cfg 569 3 :=
  Fast.Band.valid (r:=9) (k:=3) (s:=1) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 3 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
