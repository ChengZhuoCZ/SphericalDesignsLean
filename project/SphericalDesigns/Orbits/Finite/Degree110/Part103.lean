import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows611 : Fast.Chunk cfg 611 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=1) (by decide +kernel)
theorem rows613 : Fast.Chunk cfg 613 2 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)
theorem rows615 : Fast.Chunk cfg 615 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
