import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 1 :=
  Fast.Band.valid (r:=11) (k:=38) (s:=2) (by decide +kernel)
theorem rows613 : Fast.Chunk cfg 613 1 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=2) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 1 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
