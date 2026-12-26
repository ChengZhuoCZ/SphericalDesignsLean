import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows566 : Fast.Chunk cfg 566 2 :=
  Fast.Band.valid (r:=5) (k:=62) (s:=1) (by decide +kernel)
theorem rows568 : Fast.Chunk cfg 568 2 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=1) (by decide +kernel)
theorem rows570 : Fast.Chunk cfg 570 2 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
