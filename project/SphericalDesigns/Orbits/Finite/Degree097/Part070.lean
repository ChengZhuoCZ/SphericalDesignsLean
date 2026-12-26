import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows611 : Fast.Chunk cfg 611 3 :=
  Fast.Band.valid (r:=21) (k:=6) (s:=2) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 1 :=
  Fast.Band.valid (r:=21) (k:=12) (s:=2) (by decide +kernel)
theorem rows615 : Fast.Chunk cfg 615 3 :=
  Fast.Band.valid (r:=22) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
